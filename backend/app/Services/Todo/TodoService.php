<?php

namespace App\Services\Todo;

use App\Repositories\Todo\TodoRepository;

class TodoService
{
    public static function getAll()
    {
        return TodoRepository::getAll();
    }

    public static function create(array $data)
    {
        return TodoRepository::create($data);
    }

    public static function getById($id)
    {
        return TodoRepository::getById($id);
    }

    public static function update(array $data, $id)
    {
        return TodoRepository::update($data, $id);
    }

    public static function delete($id)
    {
        $result = TodoRepository::delete($id);
        if ($result) {
            return response()->json(['message' => 'Todo deleted successfully']);
        }
        return response()->json(['message' => 'Todo not found'], 404);
    }
}
