<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
    Schema::create('izins', function (Blueprint $table) {
    $table->id();
    $table->foreignId('user_id')->constrained()->onDelete('cascade');
    $table->foreignId('verifikator_id')->nullable()->constrained('users')->onDelete('set null');
    $table->string('judul');
    $table->text('isi');
    $table->enum('jenis_izin', ['cuti', 'sakit', 'izin lain']);
    $table->enum('status', ['diajukan', 'ditolak', 'direvisi', 'diterima', 'dibatalkan'])->default('diajukan');
    $table->text('komentar_verifikator')->nullable();
    $table->date('tgl_diajukan');
    $table->timestamps();
});

    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('izins');
    }
};
