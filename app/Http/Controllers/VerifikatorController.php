<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Izin;
use App\Models\User;
class VerifikatorController extends Controller
{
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

public function showUser()
{
   $users = User::where('role', 'user')->get();
    return response()->json([
        'message' => 'Data user ditemukan',
        'user' => $users
    ]);
}


public function processIzin(Request $request, $id)
{
    $request->validate([
        'status' => 'required|in:diterima,ditolak,direvisi',
        'komentar' => 'nullable|string',
    ]);

    $izin = Izin::findOrFail($id);
    $izin->status = $request->status;
    $izin->komentar_verifikator = $request->komentar;
    $izin->verifikator_id = auth()->id();
    $izin->save();

    return response()->json(['message' => 'Izin berhasil diproses']);
}


public function aktifasiUser($id)
{
    $user = User::findOrFail($id);
    $user->is_verified = 1;
    $user->save();

    return response()->json([
        'message' => 'User berhasil diaktifkan',
        'user' => $user
    ]);
}

}
