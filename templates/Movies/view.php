<div style="display:flex;justify-content:center;align-items:center;flex-direction:column;">
    <h1><?= h($movie->title) ?></h1><br/>
    <div id="poster"><img src="<?= $movie->poster ?>"></div>
    <div id="ratings">IMDB: <?= $movie->imdb_rating ?> | Metacritic: <?= $movie->metascore ?></div>
    <div id="description" style="line-height:1;">
        <p>Director: <?= $movie->director->display_name ?></p>
        <p>Actors: <?= implode(", ", array_map(fn($a) => $a->display_name, $movie->actors)) ?></p>
        <p>Released: <?= $movie->released ?></p>
        <p>Plot: <?= $movie->plot ?></p>
    </div>
</div>