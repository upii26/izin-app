<!DOCTYPE html>
<html lang="id">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Login - Sistem Pengajuan Izin</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link rel="stylesheet" href="{{ asset('assets/css/login.css') }}">
</head>

<body>
    <div class="login-box">
        <h4 class="text-center text-primary"><i class="bi bi-box-arrow-in-right"></i> Login Sistem Izin</h4>

        <form id="loginForm" class="mt-4">
            <div class="mb-3 input-group">
                <i class="bi bi-envelope icon-input"></i>
                <input type="email" name="email" id="email" autocomplete="username" class="form-control"
                    placeholder="Email" required>
            </div>

            <div class="mb-3 input-group">
                <i class="bi bi-lock icon-input"></i>
                <input type="password" name="password" id="password" autocomplete="current-password"
                    class="form-control" placeholder="Password" required>
            </div>

            <div id="errorMsg" class="text-danger text-center mb-3 small"></div>

            <button type="submit" class="btn btn-primary w-100">
                <span id="loginText">Login</span>
                <span id="loadingSpinner" class="spinner-border spinner-border-sm" role="status"
                    aria-hidden="true"></span>
            </button>
            <p class="mt-3 text-center">Silahkan Registrasi Jika Belum? <span><a
                        href="{{ url('register') }}">Register</a></span></p>
        </form>

        <p class="text-center mt-3 small text-muted">© 2025 Sistem Pengajuan Izin</p>
    </div>
    
    <script src="{{ asset('assets/js/login.js') }}"></script>
</body>
</html>
