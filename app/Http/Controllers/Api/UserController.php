<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Facades\Auth;

class UserController extends Controller
{
    private function uploadAvatar($file)
    {
        if (!$file) return null;
        $path = $file->store('avatars', 'public');
        return '/' . $path;
    }

    public function index(Request $request)
    {
        try {
            $users = User::paginate(8);
            return response()->json([
                'success' => true,
                'message' => 'Data user berhasil diambil',
                'data'    => $users,
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Terjadi kesalahan saat mengambil data',
                'errors'  => $e->getMessage(),
            ], 500);
        }
    }

    public function show($id)
    {
        $user = User::find($id);

        if (!$user) {
            return response()->json([
                'success' => false,
                'message' => 'Data tidak ditemukan',
            ], 404);
        }

        return response()->json([
            'success' => true,
            'message' => 'Detail user berhasil diambil',
            'data'    => $user,
        ], 200);
    }

    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'name'     => 'required|string|max:100',
            'email'    => 'required|email|unique:users,email',
            'password' => 'required|string|min:6',
            'avatar'   => 'nullable|image|mimes:jpg,jpeg,png,gif|max:2048',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validasi gagal',
                'errors'  => $validator->errors(),
            ], 422);
        }

        try {
            $user = new User();
            $user->name = $request->name;
            $user->email = $request->email;
            $user->password = bcrypt($request->password);
            
            if ($request->hasFile('avatar')) {
                $user->avatar = $this->uploadAvatar($request->file('avatar'));
            }
            
            $user->save();

            return response()->json([
                'success' => true,
                'message' => 'User berhasil dibuat',
                'data'    => $user,
            ], 201);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Terjadi kesalahan saat membuat user',
                'errors'  => $e->getMessage(),
            ], 500);
        }
    }

    public function update(Request $request, $id)
    {
        // Hanya user yang login boleh mengedit dirinya sendiri
        if (auth()->id() !== (int)$id) {
            return response()->json([
                'success' => false,
                'message' => 'Anda hanya boleh mengubah profil Anda sendiri.',
            ], 403);
        }

        $user = User::find($id);

        if (!$user) {
            return response()->json([
                'success' => false,
                'message' => 'User tidak ditemukan',
            ], 404);
        }

        $rules = [];
        
        if ($request->has('name')) {
            $rules['name'] = 'required|string|max:100';
        }
        
        if ($request->has('email')) {
            $rules['email'] = 'required|email|unique:users,email,' . $id;
        }
        
        if ($request->hasFile('avatar')) {
            $rules['avatar'] = 'image|mimes:jpg,jpeg,png,gif|max:2048';
        }

        $validator = Validator::make($request->all(), $rules);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validasi gagal',
                'errors'  => $validator->errors(),
            ], 422);
        }

        try {
            if ($request->hasFile('avatar')) {
                if ($user->avatar) {
                    $oldPath = str_replace('/storage/', '', $user->avatar);
                    Storage::disk('public')->delete($oldPath);
                }
                $user->avatar = $this->uploadAvatar($request->file('avatar'));
            }

            if ($request->has('name')) {
                $user->name = $request->name;
            }
            
            if ($request->has('email')) {
                $user->email = $request->email;
            }
            
            $user->save();

            return response()->json([
                'success' => true,
                'message' => 'User berhasil diperbarui',
                'data'    => $user,
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Terjadi kesalahan saat memperbarui data',
                'errors'  => $e->getMessage(),
            ], 500);
        }
    }

    public function destroy($id)
    {
        // Hanya user yang login boleh menghapus dirinya sendiri
        if (auth()->id() !== (int)$id) {
            return response()->json([
                'success' => false,
                'message' => 'Anda hanya boleh menghapus profil Anda sendiri.',
            ], 403);
        }

        $user = User::find($id);

        if (!$user) {
            return response()->json([
                'success' => false,
                'message' => 'User tidak ditemukan',
            ], 404);
        }

        try {
            if ($user->avatar) {
                $oldPath = str_replace('/storage/', '', $user->avatar);
                Storage::disk('public')->delete($oldPath);
            }
            
            $user->delete();

            return response()->json([
                'success' => true,
                'message' => 'User berhasil dihapus',
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Terjadi kesalahan saat menghapus user',
                'errors'  => $e->getMessage(),
            ], 500);
        }
    }
}