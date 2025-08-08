<!DOCTYPE html>
<html lang="id">

<head>
    <meta charset="UTF-8">
    <title>Dashboard User</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body>
    <div class="container py-4">
        <h2 class="mb-4">Dashboard Pengguna</h2>

        <!-- Form Ajukan Izin -->
        <div class="card mb-4">
            <div class="card-header">Ajukan Izin Baru</div>
            <div class="card-body">
                <form id="izinForm">
                    <div class="mb-3">
                        <label for="jenis" class="form-label">Jenis Izin</label>
                        <select class="form-select" id="jenis" required>
                            <option value="">-- Pilih --</option>
                            <option value="cuti">Cuti</option>
                            <option value="sakit">Sakit</option>
                            <option value="izin lain">Izin Lain</option>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label for="keterangan" class="form-label">Judul</label>
                        <input class="form-control" id="judul" required />
                    </div>
                    <div class="mb-3">
                        <label for="keterangan" class="form-label">Tanggal Diajukan</label>
                        <input type="date" name="tgl" class="form-control" id="tgl" required />
                    </div>
                    <div class="mb-3">
                        <label for="keterangan" class="form-label">Keterangan</label>
                        <textarea class="form-control" name="keterangan" id="keterangan" rows="2" required></textarea>
                    </div>

                    <button type="submit" class="btn btn-primary">Ajukan Izin</button>
                </form>
            </div>
        </div>

        <!-- Tabel Daftar Izin -->
        <div class="card mb-4">
            <div class="card-header">Daftar Izin Saya</div>
            <div class="card-body">
                <table class="table table-bordered" id="tabelIzin">
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Judul</th>
                            <th>Jenis</th>
                            <th>Keterangan</th>
                            <th>Verifikator</th>
                            <th>Komentar <br> Verifikator</th>
                            <th>Tanggal <br> Diajukan</th>
                            <th>Status</th>
                            <th>Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                        <!-- Data akan dimuat via JS -->
                    </tbody>
                </table>
            </div>
        </div>

        <!-- Form Update Password -->
        <div class="card">
            <div class="card-header">Ganti Password</div>
            <div class="card-body">
                <form id="passwordForm">
                    <div class="mb-3">
                        <label for="newPassword" class="form-label">Password Baru</label>
                        <input type="password" id="newPassword" class="form-control" required>

                    </div>
                    <button type="submit" class="btn btn-warning">Update Password</button>
                </form>
            </div>
        </div>
        <div class="position-absolute top-0 end-0 m-3">
            <button id="logoutBtn" class="btn btn-danger">Logout</button>
        </div>

    </div>

    <!-- Modal Edit Izin -->
    <div class="modal fade" id="modalEditIzin" tabindex="-1" aria-labelledby="modalEditIzinLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <form id="formEditIzin">
                    <div class="modal-header">
                        <h5 class="modal-title" id="modalEditIzinLabel">Edit Izin</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <input type="hidden" id="editIzinId">
                        <div class="mb-3">
                            <label for="editJudul" class="form-label">Judul</label>
                            <input type="text" class="form-control" id="editJudul" required>
                        </div>
                        <div class="mb-3">
                            <label for="jenis" class="form-label">Jenis Izin</label>
                            <select class="form-select" id="editJenis" required>
                                <option value="">-- Pilih --</option>
                                <option value="cuti">Cuti</option>
                                <option value="sakit">Sakit</option>
                                <option value="izin lain">Izin Lain</option>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label for="editJenis" class="form-label">tgl</label>
                            <input type="date" class="form-control" id="edittgl" required>
                        </div>
                        <div class="mb-3">
                            <label for="editIsi" class="form-label">Isi Izin</label>
                            <textarea class="form-control" id="editIsi" rows="4" required></textarea>
                        </div>
                        <div class="mb-3">
                            <label for="jenis" class="form-label">Status Izin</label>
                            <select class="form-select" id="editStatus" required>
                                <option value="">-- Pilih --</option>
                                <option value="diajukan">Di ajukan</option>
                                <option value="dibatalkan">Di batalkan</option>
                            </select>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="submit" class="btn btn-primary">Simpan Perubahan</button>
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Batal</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
    <script src="{{ asset('assets/js/user.js') }}"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>
