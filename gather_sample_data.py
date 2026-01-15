import requests
import os 
import json


# This file gathers data from OMDB's API and prints to STDOUT the SQL
# needed for db_init.sql. To run set an environment variable OMDB_API_KEY
# with your OMDB API key. Then run 'python gather_sample_data.py >> db_init.sql'

# It's possible to update the TITLE list below to change the movies selected.

API_KEY = os.getenv("OMDB_API_KEY", "")
TITLES = ["Wayne's world", "Pulp Fiction", "Shawshank Redemption", "The Matrix", "Toy Story", "Happy Gilmore", "The Big Lebowski", "Office Space", "My Cousin Vinny", "Sister Act"]

def split_people(actors: str) -> list[str]:
    return [actor.strip() for actor in actors.split(',')]

def process_people(data: dict) -> list[str]:
    directors: str = data.get("Director", "")
    actors: str = data.get("Actors", "")
    
    director = get_director(directors)

    return split_people(actors) + [director]

def get_director(directors: str):
    return directors.split(',')[0]

def sqlite_escape(text: str) -> str:
    return text.replace("'", "''")

def process_movie(data: dict) -> dict:
    return {
        "title": sqlite_escape(data['Title']),
        "plot": sqlite_escape(data.get("Plot", "")),
        "director": sqlite_escape(get_director(data.get("Director"))),
        "released": data.get("Released"),
        "metascore": data.get("Metascore"),
        "imdb_rating": data.get("imdbRating"),
        "poster": data.get("Poster"),
        "actors": split_people(sqlite_escape(data.get("Actors")))
    }

def print_separator(cond: bool):
    if cond:
        print(',')
    else:
        print('')

def dump_sql_string(people: list[str], movies: list[dict]):
    people = set(people) # get unique people
    people_ids = {}
    roles = []

    # Create people
    print("INSERT INTO people VALUES ")
    for index, value in enumerate(people, start=1):
        print(f"\t({index}, '{value}')", end="")
        print_separator(index != len(people))
        people_ids[value] = index
    print(";")

    # Create movies
    print("INSERT INTO movies VALUES ")
    for index, value in enumerate(movies, start=1):
        print(f"\t({index}, '{value['title']}', {people_ids[value['director']]}, '{value['plot']}', '{value['released']}', {value['metascore']}, {value['imdb_rating']}, '{value['poster']}')", end="")
        print_separator(index != len(movies))
        for a in value['actors']:
            roles.append({'actor': people_ids[a], 'movie': index})
    print(";")

    # Create Roles
    print("INSERT INTO roles VALUES ")
    for index, value in enumerate(roles, start=1):
        print(f"\t({index}, {value['actor']}, {value['movie']})", end="")
        print_separator(index != len(roles))
    print(";")

def populate_data() -> tuple[list[str], list[dict]]:
    people = []
    movies = []

    for title in TITLES:
        query = {
            "apikey": API_KEY,
            "t": title
        }
        response = requests.get("https://www.omdbapi.com/", params=query)
        try:
            data = response.json()
        except json.JSONDecodeError:
            continue
        
        people.extend(process_people(data))
        movies.append(process_movie(data))
    
    return people, movies

if __name__ == '__main__':
    people, movies = populate_data()
    dump_sql_string(people, movies)