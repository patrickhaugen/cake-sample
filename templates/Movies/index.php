<script src="https://cdn.jsdelivr.net/npm/tablesort@5.7.0/dist/tablesort.min.js"></script>
<?php echo $this->Html->css('https://cdn.jsdelivr.net/npm/tablesort@5.7.0/tablesort.min.css', ['block' => true]); ?>

<h1>Movie List</h1>
<table id="movie-list">
    <tr data-sort-method='none'>
        <th data-sort-method='none'>&nbsp;</th>
        <th>Title</th>
        <th>IMDB Rating</th>
        <th>Metacritic Rating<th>
    </tr>

    <!-- Here is where we iterate through our $articles query object, printing out article info -->

    <?php foreach ($movies as $movie): ?>
    <tr>
        <td>
            <img src="<?= $movie->poster ?>" style="height:75px;"/>
        <td>
            <?= $this->Html->link($movie->title, ['action' => 'view', $movie->id]) ?>
        </td>
        <td>
            <?= $movie->imdb_rating ?>
        </td>
        <td>
            <?= $movie->metascore ?>
        </td>
    </tr>
    <?php endforeach; ?>
</table>

<script>
    new Tablesort(document.getElementById('movie-list'));
</script>