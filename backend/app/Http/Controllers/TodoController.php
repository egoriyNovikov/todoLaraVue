<?php

namespace App\Http\Controllers;

use App\Models\Todo;
use Illuminate\Http\Request;
use App\Services\Todo\TodoService;

class TodoController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        return TodoService::getAll();
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        return TodoService::create($request->all());
    }

    /**
     * Display the specified resource.
     */
    public function show(Todo $todo)
    {
        return TodoService::getById($todo->id);
    }


    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Todo $todo)
    {
        return TodoService::update($request->all(), $todo->id);
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Todo $todo)
    {
        return TodoService::delete($todo->id);
    }
}
