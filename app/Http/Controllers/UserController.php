<?php

namespace App\Http\Controllers;


use Illuminate\Http\Request;
use App\Models\User;
use Illuminate\Support\Facades\Hash;


class UserController extends Controller
{
public function updatePassword(Request $request)
{
    $request->validate([
        'password' => 'required|string|min:6',
    ]);

    $user = $request->user(); // ← Diambil dari token

    $user->password = Hash::make($request->password);
    $user->save();

    return response()->json(['message' => 'Password berhasil diubah']);
}


}
