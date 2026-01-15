<?php
namespace App\Controller;

use App\Controller\AppController;

class MoviesController extends AppController
{
    public function index()
    {
        $movies = $this->paginate($this->Movies);
        $this->set(compact('movies'));
    }

    public function view($id = null)
    {
        $movie = $this->Movies->findById($id)->contain(['Directors', 'Actors'])->firstOrFail();
        $this->set(compact('movie'));
    }
}
?>