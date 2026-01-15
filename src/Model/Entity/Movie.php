<?php
declare(strict_types=1);

namespace App\Model\Entity;

use Cake\ORM\Entity;

/**
 * Movie Entity
 *
 * @property int $id
 * @property string $title
 * @property int|null $director_id
 * @property string|null $plot
 * @property string|null $released
 * @property int|null $metascore
 * @property float|null $imdb_rating
 * @property string|null $poster
 */
class Movie extends Entity
{
    /**
     * Fields that can be mass assigned using newEntity() or patchEntity().
     *
     * Note that when '*' is set to true, this allows all unspecified fields to
     * be mass assigned. For security purposes, it is advised to set '*' to false
     * (or remove it), and explicitly make individual fields accessible as needed.
     *
     * @var array<string, bool>
     */
    protected array $_accessible = [
        'title' => true,
        'director_id' => true,
        'plot' => true,
        'released' => true,
        'metascore' => true,
        'imdb_rating' => true,
        'poster' => true,
    ];
}
