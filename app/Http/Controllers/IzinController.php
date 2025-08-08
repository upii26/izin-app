<?php

namespace App\Http\Controllers;

use App\Models\Izin;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class IzinController extends Controller
{
    public function index()
    {
        $izin = Izin::where('user_id', Auth::id())->with('verifikator')->get();

        return response()->json($izin);
    }

    public function store(Request $request)
    {
      $request->validate([
    'judul' => 'required|string|max:255',
    'tgl' => 'required|date',
    'jenis' => 'required|in:cuti,sakit,izin lain',
    'keterangan' => 'required|string',
    ]);


        $izin = Izin::create([
            'user_id' => Auth::id(),
            'judul' => $request->judul,
            'tgl_diajukan' => $request->tgl,
            'jenis_izin' => $request->jenis,
            'isi' => $request->keterangan,
            'status' => 'diajukan',
        ]);

        return response()->json([
            'message' => 'Izin berhasil diajukan',
            'data' => $izin
        ], 201);
    }

    public function update(Request $request, $id)
    {
        $izin = Izin::where('id', $id)
                    ->where('user_id', Auth::id())
                    ->where('status', 'diajukan')
                    ->first();

        if (!$izin) {
            return response()->json(['message' => 'Izin tidak dapat diperbarui'], 403);
        }

        $request->validate([
            'judul' => 'required|string|max:255',
            'isi' => 'required|string',
            'jenis' => 'required|in:cuti,sakit,izin lain',
            'komentar_verifikator' => 'string',
            'status' => 'required|string',
        ]);

        $izin->update([
            'judul' => $request->judul,
            'isi' => $request->isi,
            'jenis_izin' => $request->jenis,
            'komentar_verifikator' => $request->komentar_verifikator,
            'status' => $request->status,
        ]);

        return response()->json([
            'message' => 'Izin berhasil diperbarui',
            'data' => $izin
        ]);
    }

    public function destroy($id)
    {
        $izin = Izin::where('id', $id)
                    ->where('user_id', Auth::id())
                    ->first();

        if (!$izin) {
            return response()->json(['message' => 'Izin tidak ditemukan'], 404);
        }

        $izin->delete();

        return response()->json(['message' => 'Izin berhasil dihapus']);
    }

public function show()
{
    $izin = Izin::with('verifikator') // tambahkan relasi verifikator
        ->where('user_id', Auth::id())
        ->latest()
        ->get();

    return response()->json([
        'izin' => $izin
    ]);
}

    // IzinController.php

public function detail($id)
{
    $izin = Izin::where('id', $id)
                ->where('user_id', auth()->id())
                ->first();

    if (!$izin) {
        return response()->json(['message' => 'Data tidak ditemukan'], 404);
    }

    return response()->json($izin);
}

}
