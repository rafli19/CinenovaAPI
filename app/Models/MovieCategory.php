<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class MovieCategory extends Model
{
    use HasFactory;

    protected $table = 'movie_category';
    protected $primaryKey = 'id';
    public $timestamps = false;

    protected $fillable = [
        'category_name'
    ];

    public function movies()
    {
        return $this->belongsToMany(
            Movie::class,
            'has_category',
            'id_category',
            'id_movie'
        );
    }
}