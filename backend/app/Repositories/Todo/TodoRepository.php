<?php

namespace App\Repositories\Todo;

use App\Models\Todo;



class TodoRepository
{
    public static function getAll()
    {
        return Todo::all();
    }

    public static function create(array $data)
    {
        return Todo::create($data);
    }

    public static function getById($id)
    {
        return Todo::find($id);
    }

    public static function update(array $data, $id)
    {
        $todo = Todo::find($id);
        if ($todo) {
            $todo->update($data);
            return $todo->fresh();
        }
        return null;
    }

    public static function delete($id)
    {
        $todo = Todo::find($id);
        if ($todo) {
            $todo->delete();
            return true;
        }
        return false;
    }
}
