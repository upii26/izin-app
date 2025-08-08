<!DOCTYPE html>
<html lang="id">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Dashboard Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body>

    <div class="container py-4">
        <h2 class="mb-4">Dashboard Admin</h2>

        <div class="row mb-3">
            <div class="col-md-4">
                <label for="filterRole" class="form-label">Filter Role</label>
                <select id="filterRole" class="form-select">
                    <option value="all">Semua</option>
                    <option value="user">User</option>
                    <option value="verifikator">Verifikator</option>
                </select>
            </div>
        </div>

        <div class="card mb-4">
            <div class="card-header">Data Pengguna</div>
            <div class="card-body table-responsive">
                <table class="table table-bordered table-hover" id="userTable">
                    <thead class="table-light">
                        <tr>
                            <th>No</th>
                            <th>Nama</th>
                            <th>Email</th>
                            <th>Status Verifikasi</th>
                            <th>Role</th>
                            <th>Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="card mb-4">
            <div class="card-header">Tambah Verifikator</div>
            <div class="card-body">
                <form id="formTambahVerifikator">
                    <div class="mb-3">
                        <label for="verifikatorName" class="form-label">Nama</label>
                        <input type="text" class="form-control" id="verifikatorName" required>
                    </div>
                    <div class="mb-3">
                        <label for="verifikatorEmail" class="form-label">Email</label>
                        <input type="email" class="form-control" id="verifikatorEmail" required>
                    </div>
                    <div class="mb-3">
                        <label for="verifikatorPassword" class="form-label">Password</label>
                        <input type="password" class="form-control" id="verifikatorPassword" required>
                    </div>
                    <button type="submit" class="btn btn-primary">Tambah Verifikator</button>
                </form>
            </div>
        </div>

        <div class="card mb-4">
            <div class="card-header">Data Pengajuan Izin</div>
            <div class="card-body table-responsive">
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
                        </tr>
                    </thead>
                    <tbody>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="card mb-5">
            <div class="card-header">Reset Password Pengguna</div>
            <div class="card-body">
                <form id="formResetPassword">
                    <div class="mb-3">
                        <label for="resetUserEmail" class="form-label">Email Pengguna</label>
                        <input type="email" class="form-control" id="resetUserEmail" required>
                    </div>
                    <div class="mb-3">
                        <label for="newPassword" class="form-label">Password Baru</label>
                        <input type="password" class="form-control" id="newPassword" required>
                    </div>
                    <button type="submit" class="btn btn-danger">Reset Password</button>
                </form>
            </div>
        </div>
    </div>

    <!-- Modal Ubah Role -->
    <div class="modal fade" id="modalRole" tabindex="-1" aria-labelledby="modalRoleLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content p-3">
                <div class="modal-header">
                    <h5 class="modal-title" id="modalRoleLabel">Ubah Role Pengguna</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" id="userIdRole">
                    <div class="mb-3">
                        <label for="selectRole" class="form-label">Pilih Role</label>
                        <select id="selectRole" class="form-select">
                            <option value="admin">Admin</option>
                            <option value="verifikator">Verifikator</option>
                            <option value="user">User</option>
                        </select>
                    </div>
                </div>
                <div class="modal-footer">
                    <button onclick="submitRole()" class="btn btn-primary">Simpan</button>
                    <button class="btn btn-secondary" data-bs-dismiss="modal">Batal</button>
                </div>
            </div>
        </div>
    </div>

    <div class="position-absolute top-0 end-0 m-3">
        <button id="logoutBtn" class="btn btn-danger">Logout</button>
    </div>

    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="{{ asset('assets/js/admin.js') }}"></script>
</body>

</html>
