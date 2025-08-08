<?php

namespace App\Http\Controllers;
use App\Models\User;
use App\Models\Izin;
use Illuminate\Support\Facades\Hash;
use Illuminate\Http\Request;

class AdminController extends Controller
{
    public function allUsers()
{
   $users = User::all();
    return response()->json([
        'message' => 'Data user ditemukan',
        'user' => $users
    ]);
}

public function updateRole(Request $request, $userId)
{
    $user = User::findOrFail($userId);

    $user->role = $request->input('role');
    $user->save();

    return response()->json(['message' => 'Role berhasil diubah']);
}

    public function addverifikator(Request $request)
{
    $validated = $request->validate([
        'name' => 'required|string|max:255',
        'email' => 'required|email|unique:users',
        'password' => 'required|min:6',
    ]);

    $user = User::create([
        'name' => $validated['name'],
        'email' => $validated['email'],
        'password' => bcrypt($validated['password']),
        'role' => 'verifikator',
        'is_verified' => true,
    ]);

    $token = $user->createToken('api_token')->plainTextToken;

     return response()->json([
        'message' => 'Register successful',
        'token' => $token,
        'user' => $user,
    ]);
}

   public function showIzin()
{
    $izin = Izin::with('user','verifikator')
        ->orderBy('created_at', 'desc')
        ->get();

    return response()->json([
        'message' => 'Data izin ditemukan',
        'izin' => $izin
    ]);
}

public function resetPassword(Request $request)
{
    $validated = $request->validate([
        'email' => 'required|email|exists:users,email',
        'password' => 'required|min:6'
    ]);

    $user = User::where('email', $validated['email'])->first();

    if (!$user) {
        return response()->json(['message' => 'Pengguna tidak ditemukan'], 404);
    }

    $user->password = Hash::make($validated['password']);
    $user->save();

    return response()->json(['message' => 'Password berhasil direset']);
}

}
