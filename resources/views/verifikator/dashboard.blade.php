<!DOCTYPE html>
<html lang="id">

<head>
    <meta charset="UTF-8">
    <title>Dashboard Verifikator</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body>
    <div class="container mt-5">
        <h2>📋 Verifikasi Pengguna</h2>

        <div class="mb-3">
            <label for="filterUser" class="form-label">Filter Pengguna</label>
            <select id="filterUser" class="form-select">
                <option value="all">Semua</option>
                <option value="1">Terverifikasi</option>
                <option value="0">Belum Terverifikasi</option>
            </select>
        </div>

        <table class="table table-bordered" id="userTable">
            <thead class="table-light">
                <tr>
                    <th>No</th>
                    <th>Nama</th>
                    <th>Email</th>
                    <th>Status Verifikasi</th>
                    <th>Verifikasi</th>
                    <th>Aksi</th>
                </tr>
            </thead>
            <tbody>
            </tbody>
        </table>

        <hr class="my-5">

        <h2>🗂️ Daftar Pengajuan Izin</h2>
        <div class="mb-3">
            <label for="filterIzin" class="form-label">Filter Status</label>
            <select id="filterIzin" class="form-select">
                <option value="all">Semua</option>
                <option value="diajukan">Diajukan</option>
                <option value="ditolak">Ditolak</option>
                <option value="direvisi">Direvisi</option>
                <option value="diterima">Diterima</option>
            </select>
        </div>

        <table class="table table-bordered" id="tabelIzin">
            <thead>
                <tr>
                    <th>#</th>
                    <th>Mengajukan</th>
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
            </tbody>
        </table>
    </div>

    <!-- Modal Konfirmasi -->
    <div class="modal fade" id="modalKonfirmasi" tabindex="-1" aria-labelledby="modalKonfirmasiLabel"
        aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <form id="formKonfirmasi">
                    <div class="modal-header">
                        <h5 class="modal-title" id="modalKonfirmasiLabel">Konfirmasi Izin</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Tutup"></button>
                    </div>
                    <div class="modal-body">
                        <input type="hidden" id="izinId">
                        <div class="mb-3">
                            <label for="komentar" class="form-label">Komentar</label>
                            <textarea class="form-control" id="komentar" rows="4" placeholder="Tulis komentar..."></textarea>
                        </div>
                        <div class="mb-3">
                            <label for="status" class="form-label">Status</label>
                            <select class="form-select" id="status">
                                <option value="diterima">Terima</option>
                                <option value="ditolak">Tolak</option>
                                <option value="direvisi">Revisi</option>
                            </select>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="submit" class="btn btn-primary">Kirim</button>
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Batal</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
    <div class="position-absolute top-0 end-0 m-3">
        <button id="logoutBtn" class="btn btn-danger">Logout</button>
    </div>

    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="{{ asset('assets/js/verifikator.js') }}"></script>

</body>

</html>
