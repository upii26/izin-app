 document.getElementById('registerForm').addEventListener('submit', async function(e) {
            e.preventDefault();

            const name = document.getElementById('name').value;
            const email = document.getElementById('email').value;
            const password = document.getElementById('password').value;


            const errorMsg = document.getElementById('errorMsg');
            const successMsg = document.getElementById('successMsg');
            const registerText = document.getElementById('registerText');
            const loadingSpinner = document.getElementById('loadingSpinner');

            errorMsg.textContent = '';
            successMsg.textContent = '';
            registerText.style.display = 'none';
            loadingSpinner.style.display = 'inline-block';

            try {
                const response = await fetch('http://127.0.0.1:8000/api/register/process', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json',
                        'Accept': 'application/json'
                    },
                    body: JSON.stringify({
                        name,
                        email,
                        password
                    })
                });

                const result = await response.json();

                if (!response.ok) {
                    if (result.errors) {
                        const errors = Object.values(result.errors).flat().join(', ');
                        throw new Error(errors);
                    }
                    throw new Error(result.message || 'Registrasi gagal.');
                }

                successMsg.textContent = 'Registrasi berhasil! Silakan login.';
                document.getElementById('registerForm').reset();

            } catch (error) {
                errorMsg.textContent = error.message;
            } finally {
                registerText.style.display = 'inline';
                loadingSpinner.style.display = 'none';
            }
        });