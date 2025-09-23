<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\TodoController;

Route::get('/todos', [TodoController::class, 'index']); // get all todos
Route::post('/todos', [TodoController::class, 'store']); // create a new todo
Route::get('/todos/{todo}', [TodoController::class, 'show']); // get a single todo
Route::put('/todos/{todo}', [TodoController::class, 'update']); // update a todo
Route::delete('/todos/{todo}', [TodoController::class, 'destroy']);
