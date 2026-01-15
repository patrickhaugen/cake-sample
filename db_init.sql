CREATE TABLE people (
    id INTEGER PRIMARY KEY,
    display_name TEXT
);

CREATE TABLE movies (
    id INTEGER PRIMARY KEY,
    title VARCHAR NOT NULL,
    director_id INTEGER,
    plot TEXT,
    released TEXT,
    metascore INTEGER,
    imdb_rating REAL,
    poster TEXT, -- A URL to the poster image
	FOREIGN KEY (director_id) REFERENCES people(id) ON DELETE RESTRICT
);

CREATE TABLE roles (
    id INTEGER PRIMARY KEY,
	person_id INTEGER,
	movie_id INTEGER,
    FOREIGN KEY (person_id) REFERENCES people(id) ON DELETE RESTRICT
    FOREIGN KEY (movie_id) REFERENCES movies(id) ON DELETE RESTRICT
);

-- Populate initial data --
-- python gather_sample_data.py >> db_init.sql
INSERT INTO people VALUES 
	(1, 'Mike Myers'),
	(2, 'Tim Robbins'),
	(3, 'Penelope Spheeris'),
	(4, 'Ralph Macchio'),
	(5, 'Quentin Tarantino'),
	(6, 'Uma Thurman'),
	(7, 'Keanu Reeves'),
	(8, 'Julie Bowen'),
	(9, 'Christopher McDonald'),
	(10, 'Julianne Moore'),
	(11, 'John Goodman'),
	(12, 'John Travolta'),
	(13, 'Don Rickles'),
	(14, 'Harvey Keitel'),
	(15, 'Tim Allen'),
	(16, 'Ron Livingston'),
	(17, 'Marisa Tomei'),
	(18, 'Carrie-Anne Moss'),
	(19, 'Maggie Smith'),
	(20, 'Tom Hanks'),
	(21, 'Morgan Freeman'),
	(22, 'Frank Darabont'),
	(23, 'Whoopi Goldberg'),
	(24, 'Dana Carvey'),
	(25, 'Lana Wachowski'),
	(26, 'Jennifer Aniston'),
	(27, 'Laurence Fishburne'),
	(28, 'Joe Pesci'),
	(29, 'Adam Sandler'),
	(30, 'David Herman'),
	(31, 'Rob Lowe'),
	(32, 'Samuel L. Jackson'),
	(33, 'Joel Coen'),
	(34, 'John Lasseter'),
	(35, 'Emile Ardolino'),
	(36, 'Dennis Dugan'),
	(37, 'Bob Gunton'),
	(38, 'Mike Judge'),
	(39, 'Jonathan Lynn'),
	(40, 'Jeff Bridges')
;
INSERT INTO movies VALUES 
	(1, 'Wayne''s World', 3, 'Two slacker friends try to promote their public-access cable show.', '14 Feb 1992', 57, 7.0, 'https://m.media-amazon.com/images/M/MV5BZGNlZDY1ZTEtZTMxOS00ZjQ5LThjODUtYTBmMWYyMjAxZDdiXkEyXkFqcGc@._V1_SX300.jpg'),
	(2, 'Pulp Fiction', 5, 'The lives of two mob hitmen, a boxer, a gangster and his wife, and a pair of diner bandits intertwine in four tales of violence and redemption.', '14 Oct 1994', 95, 8.8, 'https://m.media-amazon.com/images/M/MV5BYTViYTE3ZGQtNDBlMC00ZTAyLTkyODMtZGRiZDg0MjA2YThkXkEyXkFqcGc@._V1_SX300.jpg'),
	(3, 'The Shawshank Redemption', 22, 'A banker convicted of uxoricide forms a friendship over a quarter century with a hardened convict, while maintaining his innocence and trying to remain hopeful through simple compassion.', '14 Oct 1994', 82, 9.3, 'https://m.media-amazon.com/images/M/MV5BMDAyY2FhYjctNDc5OS00MDNlLThiMGUtY2UxYWVkNGY2ZjljXkEyXkFqcGc@._V1_SX300.jpg'),
	(4, 'The Matrix', 25, 'When a beautiful stranger leads computer hacker Neo to a forbidding underworld, he discovers the shocking truth--the life he knows is the elaborate deception of an evil cyber-intelligence.', '31 Mar 1999', 73, 8.7, 'https://m.media-amazon.com/images/M/MV5BN2NmN2VhMTQtMDNiOS00NDlhLTliMjgtODE2ZTY0ODQyNDRhXkEyXkFqcGc@._V1_SX300.jpg'),
	(5, 'Toy Story', 34, 'A cowboy doll is profoundly jealous when a new spaceman action figure supplants him as the top toy in a boy''s bedroom. When circumstances separate them from their owner, the duo have to put aside their differences to return to him.', '22 Nov 1995', 96, 8.3, 'https://m.media-amazon.com/images/M/MV5BZTA3OWVjOWItNjE1NS00NzZiLWE1MjgtZDZhMWI1ZTlkNzYwXkEyXkFqcGc@._V1_SX300.jpg'),
	(6, 'Happy Gilmore', 36, 'After his grandmother''s house is repossessed by the IRS, a bad tempered hockey player takes his talents to golf to earn the big bucks and get his grandmothers house back.', '16 Feb 1996', 31, 7.0, 'https://m.media-amazon.com/images/M/MV5BMzMyZTM1MTMtNDdjOS00NzIzLTkxY2QtZTU4OGYxOTUwNDMxXkEyXkFqcGc@._V1_SX300.jpg'),
	(7, 'The Big Lebowski', 33, 'Jeff "The Dude" Lebowski, mistaken for a millionaire of the same name, seeks restitution for his ruined rug and enlists his bowling buddies to help get it.', '06 Mar 1998', 71, 8.1, 'https://m.media-amazon.com/images/M/MV5BY2E3OWQ5OWYtYTRkMC00NjVjLWIzZDQtNmRmM2ZiYTIyYmYxXkEyXkFqcGc@._V1_SX300.jpg'),
	(8, 'Office Space', 38, 'Three company workers who hate their jobs decide to rebel against their greedy boss.', '19 Feb 1999', 68, 7.6, 'https://m.media-amazon.com/images/M/MV5BOTA5MzQ3MzI1NV5BMl5BanBnXkFtZTgwNTcxNTYxMTE@._V1_SX300.jpg'),
	(9, 'My Cousin Vinny', 39, 'Two New Yorkers accused of murder in rural Alabama while on their way back to college call in the help of one of their cousins, a loudmouth lawyer with no trial experience.', '13 Mar 1992', 68, 7.6, 'https://m.media-amazon.com/images/M/MV5BMTQxNDYzMTg1M15BMl5BanBnXkFtZTgwNzk4MDgxMTE@._V1_SX300.jpg'),
	(10, 'Sister Act', 35, 'When a nightclub singer is forced to take refuge from the mob in a convent, she ends up turning the convent choir into a soulful chorus complete with a Motown repertoire, until the sudden celebrity of the choir jeopardizes her ide...', '29 May 1992', 51, 6.5, 'https://m.media-amazon.com/images/M/MV5BMjIzOTU0ODItMzcyMi00YzFjLTk3MzktNTQ2YjZmN2E0NTBkXkEyXkFqcGc@._V1_SX300.jpg')
;
INSERT INTO roles VALUES 
	(1, 1, 1),
	(2, 24, 1),
	(3, 31, 1),
	(4, 12, 2),
	(5, 6, 2),
	(6, 32, 2),
	(7, 2, 3),
	(8, 21, 3),
	(9, 37, 3),
	(10, 7, 4),
	(11, 27, 4),
	(12, 18, 4),
	(13, 20, 5),
	(14, 15, 5),
	(15, 13, 5),
	(16, 29, 6),
	(17, 9, 6),
	(18, 8, 6),
	(19, 40, 7),
	(20, 11, 7),
	(21, 10, 7),
	(22, 16, 8),
	(23, 26, 8),
	(24, 30, 8),
	(25, 28, 9),
	(26, 17, 9),
	(27, 4, 9),
	(28, 23, 10),
	(29, 19, 10),
	(30, 14, 10)
;
