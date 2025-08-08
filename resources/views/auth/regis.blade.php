<!DOCTYPE html>
<html lang="id">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Registrasi - Sistem Pengajuan Izin</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="{{ asset('assets/css/regis.css') }}">
</head>

<body>

    <div class="register-box">
        <h4 class="text-center text-primary"><i class="bi bi-person-plus"></i> Registrasi Pengguna</h4>

        <form id="registerForm" class="mt-4">
            <div class="mb-3 input-group">
                <i class="bi bi-person icon-input"></i>
                <input type="text" name="name" id="name" class="form-control" placeholder="Nama lengkap"
                    required>
            </div>

            <div class="mb-3 input-group">
                <i class="bi bi-envelope icon-input"></i>
                <input type="email" name="email" id="email" class="form-control" placeholder="Email" required
                    autocomplete="username">
            </div>

            <div class="mb-3 input-group">
                <i class="bi bi-lock icon-input"></i>
                <input type="password" name="password" id="password" class="form-control" placeholder="Password"
                    required autocomplete="new-password">
            </div>

            <div id="errorMsg" class="text-danger text-center mb-3 small"></div>
            <div id="successMsg" class="text-success text-center mb-3 small"></div>

            <button type="submit" class="btn btn-success w-100">
                <span id="registerText">Daftar</span>
                <span id="loadingSpinner" class="spinner-border spinner-border-sm" role="status"
                    aria-hidden="true"></span>
            </button>

            <p class="text-center mt-3 small">Sudah punya akun? <a href="{{ url('/') }}">Login</a></p>
        </form>

        <p class="text-center mt-3 small text-muted">© 2025 Sistem Pengajuan Izin</p>
    </div>

    <script src="{{ asset('assets/js/regis.js') }}"></script>
</body>

</html>
