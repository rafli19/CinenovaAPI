<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\MovieController;
use App\Http\Controllers\Api\MovieCategoryController;
use App\Http\Controllers\Api\UserController;

// Semua route di-wrap dengan prefix 'v1'
Route::prefix('v1')->group(function () {
    
    // === Public Routes (tidak perlu login) ===
    
    // Auth
    Route::post('/register', [AuthController::class, 'register'])->name('api.register');
    Route::post('/login', [AuthController::class, 'login'])->name('api.login');
    
    // Movies
    Route::prefix('movies')->group(function () {
        Route::get('/', [MovieController::class, 'index'])->name('api.movies.index');
        Route::get('/{id}', [MovieController::class, 'show'])->name('api.movies.show');
    });
    
    // Categories
    Route::prefix('categories')->group(function () {
        Route::get('/', [MovieCategoryController::class, 'index'])->name('api.categories.index');
        Route::get('/{id}', [MovieCategoryController::class, 'show'])->name('api.categories.show');
    });
    
    // Users (public read-only)
    Route::get('/users', [UserController::class, 'index'])->name('api.users.index');
    Route::get('/users/{id}', [UserController::class, 'show'])->name('api.users.show');
    
    // === Protected Routes (harus login) ===
    Route::middleware('auth:sanctum')->group(function () {
        
        // Auth
        Route::post('/logout', [AuthController::class, 'logout'])->name('api.logout');
        Route::get('/me', [AuthController::class, 'me'])->name('api.me');
        
        // Movie CRUD
        Route::prefix('movies')->group(function () {
            Route::post('/', [MovieController::class, 'store'])->name('api.movies.store');
            Route::put('/{id}', [MovieController::class, 'update'])->name('api.movies.update');
            Route::delete('/{id}', [MovieController::class, 'destroy'])->name('api.movies.destroy');
        });
        
        // Category CRUD
        Route::prefix('categories')->group(function () {
            Route::post('/', [MovieCategoryController::class, 'store'])->name('api.categories.store');
            Route::put('/{id}', [MovieCategoryController::class, 'update'])->name('api.categories.update');
            Route::delete('/{id}', [MovieCategoryController::class, 'destroy'])->name('api.categories.destroy');
        });
        
        // User CRUD
        Route::prefix('users')->group(function () {
            Route::post('/', [UserController::class, 'store'])->name('api.users.store');
            Route::put('/{id}', [UserController::class, 'update'])->name('api.users.update');
            Route::delete('/{id}', [UserController::class, 'destroy'])->name('api.users.destroy');
        });
        
    });
    
});