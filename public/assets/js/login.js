document.getElementById('loginForm').addEventListener('submit', async function(e) {
    e.preventDefault();

    const email = document.getElementById('email').value.trim();
    const password = document.getElementById('password').value.trim();
    const errorMsg = document.getElementById('errorMsg');
    const loginText = document.getElementById('loginText');
    const loadingSpinner = document.getElementById('loadingSpinner');

    errorMsg.textContent = '';
    loginText.style.display = 'none';
    loadingSpinner.style.display = 'inline-block';

    try {
        const response = await fetch('http://127.0.0.1:8000/api/login/process', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
                'Accept': 'application/json'
            },
            body: JSON.stringify({ email, password })
            
        });

        const result = await response.json();

        if (!response.ok) {
            throw new Error(result.message || 'Login gagal.');
        }

        localStorage.setItem('token', result.token);

        const dashboardRes = await fetch('http://127.0.0.1:8000/api/dashboard', {
            headers: {
                'Authorization': 'Bearer ' + result.token,
                'Accept': 'application/json'
            }
        });

        const dashboardData = await dashboardRes.json();

        if (dashboardRes.ok && dashboardData.redirect) {
            window.location.href = dashboardData.redirect;
        } else {
            throw new Error('Gagal mendapatkan role pengguna.');
        }

    } catch (error) {
        errorMsg.textContent = error.message;
        loginText.style.display = 'inline';
        loadingSpinner.style.display = 'none';
    }
});