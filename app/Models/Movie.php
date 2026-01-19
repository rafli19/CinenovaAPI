<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Movie extends Model
{
    use HasFactory;

    protected $table = 'movies';
    protected $primaryKey = 'id';
    public $timestamps = true;

    protected $fillable = [
        'title',
        'release_year',
        'duration_minutes',
        'director',
        'rating',
        'poster',
        'synopsis'
    ];

    protected $appends = ['rating_class'];

    public function categories()
    {
        return $this->belongsToMany(
            MovieCategory::class,
            'has_category',
            'id_movie',
            'id_category',
            'id',
            'id'
        );
    }

    public function users()
    {
        return $this->belongsToMany(
            User::class,
            'watch',
            'id_movie',
            'id_user',
            'id',
            'id'
        );
    }

    public function getRatingClassAttribute()
    {
        if ($this->rating >= 8.5) {
            return 'Top Rated';
        } elseif ($this->rating >= 7.0) {
            return 'Popular';
        } else {
            return 'Regular';
        }
    }

    public function scopeSearch($query, $search)
    {
        if ($search) {
            return $query->where('title', 'like', '%' . $search . '%');
        }
        return $query;
    }

    public function scopeByCategory($query, $categoryId)
    {
        if ($categoryId) {
            return $query->whereHas('categories', function ($q) use ($categoryId) {
                $q->where('movie_category.id', $categoryId);
            });
        }
        return $query;
    }

    public function scopeSortBy($query, $sortBy, $order = 'asc')
    {
        if ($sortBy) {
            return $query->orderBy($sortBy, $order);
        }
        return $query;
    }
}