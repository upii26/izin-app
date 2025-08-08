<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Izin extends Model
{
    protected $fillable = [
        'user_id',
        'verifikator_id',
        'judul',
        'isi',
        'jenis_izin',
        'status',
        'komentar_verifikator',
        'tgl_diajukan',
    ];

    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function verifikator()
    {
        return $this->belongsTo(User::class, 'verifikator_id');
    }
    
}
