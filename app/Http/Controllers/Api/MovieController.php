<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Movie;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\Storage;

class MovieController extends Controller
{
    private function uploadPoster($file)
    {
        if (!$file) return null;

        $path = $file->storeAs('posters', uniqid() . '.' . $file->getClientOriginalExtension(), 'public');
        return Storage::url($path);
    }

    public function index(Request $request)
    {
        try {
            $query = Movie::with('categories');

            if ($request->has('search')) {
                $query->search($request->search);
            }

            if ($request->has('category_id')) {
                $query->byCategory($request->category_id);
            }

            if ($request->has('sort_by')) {
                $sortBy = $request->sort_by;
                $order = $request->get('order', 'asc');
                $query->sortBy($sortBy, $order);
            }

            $movies = $query->paginate(8);

            $data = $movies->map(function ($movie) {
                return [
                    'id' => $movie->id,
                    'title' => $movie->title,
                    'release_year' => $movie->release_year,
                    'duration_minutes' => $movie->duration_minutes,
                    'director' => $movie->director,
                    'rating' => (float) $movie->rating,
                    'rating_class' => $movie->rating_class,
                    'poster' => $movie->poster,
                    'synopsis' => $movie->synopsis,
                    'category' => $movie->categories->pluck('category_name')->join(', '),
                    'categories' => $movie->categories->map(function ($category) {
                        return [
                            'id' => $category->id,
                            'name' => $category->category_name
                        ];
                    })
                ];
            });

            return response()->json([
                'success' => true,
                'message' => 'Data film berhasil diambil',
                'data' => $data,
                'total_pages' => $movies->lastPage()
            ], 200);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Terjadi kesalahan saat mengambil data',
                'errors' => $e->getMessage()
            ], 500);
        }
    }

    public function show($id)
    {
        try {
            $movie = Movie::with('categories')->find($id);

            if (!$movie) {
                return response()->json([
                    'success' => false,
                    'message' => 'Data tidak ditemukan'
                ], 404);
            }

            $data = [
                'id' => $movie->id,
                'title' => $movie->title,
                'release_year' => $movie->release_year,
                'duration_minutes' => $movie->duration_minutes,
                'director' => $movie->director,
                'rating' => (float) $movie->rating,
                'rating_class' => $movie->rating_class,
                'poster' => $movie->poster,
                'synopsis' => $movie->synopsis,
                'categories' => $movie->categories->map(function ($category) {
                    return [
                        'id' => $category->id,
                        'name' => $category->category_name
                    ];
                })
            ];

            return response()->json([
                'success' => true,
                'message' => 'Detail film berhasil diambil',
                'data' => $data
            ], 200);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Terjadi kesalahan saat mengambil data',
                'errors' => $e->getMessage()
            ], 500);
        }
    }

    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'title' => 'required|string|max:100',
            'release_year' => 'required|integer|min:2009|max:2027',
            'duration_minutes' => 'required|integer|min:1',
            'director' => 'required|string|max:100',
            'rating' => 'required|numeric|min:0|max:10',
            'synopsis' => 'nullable|string',
            'category_ids' => 'required|array',
            'category_ids.*' => 'exists:movie_category,id',
            'poster' => 'nullable|image|mimes:jpg,jpeg,png,gif|max:2048',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validasi gagal',
                'errors' => $validator->errors()
            ], 422);
        }

        try {
            $posterUrl = $this->uploadPoster($request->file('poster'));

            $movie = Movie::create([
                'title' => $request->title,
                'release_year' => $request->release_year,
                'duration_minutes' => $request->duration_minutes,
                'director' => $request->director,
                'rating' => $request->rating,
                'synopsis' => $request->synopsis,
                'poster' => $posterUrl,
            ]);

            if ($request->has('category_ids')) {
                $movie->categories()->attach($request->category_ids);
            }

            $movie->load('categories');

            $data = [
                'id' => $movie->id,
                'title' => $movie->title,
                'release_year' => $movie->release_year,
                'duration_minutes' => $movie->duration_minutes,
                'director' => $movie->director,
                'rating' => (float) $movie->rating,
                'rating_class' => $movie->rating_class,
                'poster' => $movie->poster,
                'synopsis' => $movie->synopsis,
                'categories' => $movie->categories->map(function ($category) {
                    return [
                        'id' => $category->id,
                        'name' => $category->category_name
                    ];
                })
            ];

            return response()->json([
                'success' => true,
                'message' => 'Film berhasil ditambahkan',
                'data' => $data
            ], 201);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Terjadi kesalahan saat menambahkan data',
                'errors' => $e->getMessage()
            ], 500);
        }
    }

    public function update(Request $request, $id)
    {
        $movie = Movie::find($id);

        if (!$movie) {
            return response()->json([
                'success' => false,
                'message' => 'Data tidak ditemukan'
            ], 404);
        }

        $validator = Validator::make($request->all(), [
            'title' => 'required|string|max:100',
            'release_year' => 'required|integer|min:1900|max:2030',
            'duration_minutes' => 'required|integer|min:1',
            'director' => 'required|string|max:100',
            'rating' => 'required|numeric|min:0|max:10',
            'synopsis' => 'nullable|string',
            'category_ids' => 'required|array',
            'category_ids.*' => 'exists:movie_category,id',
            'poster' => 'nullable|image|mimes:jpg,jpeg,png,gif|max:2048',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validasi gagal',
                'errors' => $validator->errors()
            ], 422);
        }

        try {
            if ($request->hasFile('poster')) {
                if ($movie->poster) {
                    Storage::disk('public')->delete(str_replace('/storage/', '', $movie->poster));
                }
                $posterUrl = $this->uploadPoster($request->file('poster'));
                $movie->poster = $posterUrl;
            }

            $movie->update([
                'title' => $request->title,
                'release_year' => $request->release_year,
                'duration_minutes' => $request->duration_minutes,
                'director' => $request->director,
                'rating' => $request->rating,
                'synopsis' => $request->synopsis,
            ]);

            if ($request->has('category_ids')) {
                $movie->categories()->sync($request->category_ids);
            }

            $movie->load('categories');

            $data = [
                'id' => $movie->id,
                'title' => $movie->title,
                'release_year' => $movie->release_year,
                'duration_minutes' => $movie->duration_minutes,
                'director' => $movie->director,
                'rating' => (float) $movie->rating,
                'rating_class' => $movie->rating_class,
                'poster' => $movie->poster,
                'synopsis' => $movie->synopsis,
                'categories' => $movie->categories->map(function ($category) {
                    return [
                        'id' => $category->id,
                        'name' => $category->category_name
                    ];
                })
            ];

            return response()->json([
                'success' => true,
                'message' => 'Film berhasil diupdate',
                'data' => $data
            ], 200);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Terjadi kesalahan saat mengupdate data',
                'errors' => $e->getMessage()
            ], 500);
        }
    }

    public function destroy($id)
    {
        try {
            $movie = Movie::find($id);

            if (!$movie) {
                return response()->json([
                    'success' => false,
                    'message' => 'Data tidak ditemukan'
                ], 404);
            }

            if ($movie->poster) {
                Storage::disk('public')->delete(str_replace('/storage/', '', $movie->poster));
            }

            $movie->delete();

            return response()->json([
                'success' => true,
                'message' => 'Film berhasil dihapus'
            ], 200);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Terjadi kesalahan saat menghapus data',
                'errors' => $e->getMessage()
            ], 500);
        }
    }
}