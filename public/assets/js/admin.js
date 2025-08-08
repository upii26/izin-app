   const token = localStorage.getItem('token');
        const apiUrl = 'http://127.0.0.1:8000/api';

        document.getElementById('filterRole').addEventListener('change', function() {
            const selected = this.value.toLowerCase();
            const rows = document.querySelectorAll('#userTable tbody tr');

            rows.forEach(row => {
                const statusCell = row.querySelector('td:nth-child(5)');
                const statusText = statusCell ? statusCell.textContent.trim().toLowerCase() : '';

                const showRow = (selected === 'all') || (statusText === selected);
                row.style.display = showRow ? '' : 'none';
            });
        });

        async function loadUser() {
            const res = await fetch(`${apiUrl}/admin/users`, {
                headers: {
                    'Authorization': `Bearer ${token}`,
                    'Accept': 'application/json'
                }
            });
            const data = await res.json();
            const tbody = document.querySelector('#userTable tbody');
            tbody.innerHTML = '';
            (data.user || []).forEach((user, i) => {
                tbody.innerHTML += `
                <tr>
                    <td>${i + 1}</td>
                    <td>${user.name}</td>
                    <td>${user.email}</td>
                    <td>${user.is_verified == 1 ? 'Aktif' : 'Tidak Aktif'}</td>
                    <td>${user.role??'-'}</td>
                    <td>
                     <button class="btn btn-sm btn-danger me-1" onclick="openRoleModal(${user.id}, '${user.role}')">Ubah Role</button>

                    </td>
                </tr>
            `;
            });
        }

        let selectedUserId = null;

        function openRoleModal(userId, currentRole) {
            selectedUserId = userId;
            document.getElementById('userIdRole').value = userId;
            document.getElementById('selectRole').value = currentRole;
            new bootstrap.Modal(document.getElementById('modalRole')).show();
        }

        async function submitRole() {
            const userId = document.getElementById('userIdRole').value;
            const newRole = document.getElementById('selectRole').value;

            const res = await fetch(`${apiUrl}/admin/${userId}/role`, {
                method: 'PUT',
                headers: {
                    'Authorization': `Bearer ${token}`,
                    'Content-Type': 'application/json',
                    'Accept': 'application/json'
                },
                body: JSON.stringify({
                    role: newRole
                })
            });

            const result = await res.json();

            if (res.ok) {
                alert('Role berhasil diubah');
                document.getElementById('modalRole').querySelector('.btn-close').click();
                loadUser();
            } else {
                alert('Gagal mengubah role: ' + (result.message || 'Unknown error'));
            }
        }

        document.getElementById('formTambahVerifikator').addEventListener('submit', async function(e) {
            e.preventDefault();

            const name = document.getElementById('verifikatorName').value;
            const email = document.getElementById('verifikatorEmail').value;
            const password = document.getElementById('verifikatorPassword').value;

            try {
                const res = await fetch(`${apiUrl}/admin/add/verifikator`, {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json',
                        'Authorization': `Bearer ${token}`,
                        'Accept': 'application/json'
                    },
                    body: JSON.stringify({
                        name,
                        email,
                        password
                    })
                });

                const result = await res.json();

                if (res.ok) {
                    alert('Verifikator berhasil ditambahkan');
                    document.getElementById('formTambahVerifikator').reset();
                    loadUser?.();
                } else {
                    alert('Gagal menambahkan verifikator: ' + (result.message || JSON.stringify(result
                        .errors)));
                }
            } catch (error) {
                alert('Terjadi kesalahan: ' + error.message);
            }
        });

        async function loadIzin() {
            const res = await fetch(`${apiUrl}/admin/izin`, {
                headers: {
                    'Authorization': `Bearer ${token}`,
                    'Accept': 'application/json'
                }
            });
            const data = await res.json();
            const tbody = document.querySelector('#tabelIzin tbody');
            tbody.innerHTML = '';
            (data.izin || []).forEach((izin, i) => {
                tbody.innerHTML += `
                <tr>
                    <td>${i + 1}</td>
                    <td>${izin.user.name}</td>
                    <td>${izin.judul}</td>
                    <td>${izin.jenis_izin}</td>
                    <td>${izin.isi}</td>
                    <td>${izin.verifikator ? izin.verifikator.name : '-'}</td>
                    <td>${izin.komentar_verifikator ?? '-'}</td>
                    <td>${izin.tgl_diajukan}</td>
                    <td>
                        <span class="badge ${getStatusClass(izin.status)}">${izin.status}</span>
                    </td>
                </tr>
            `;
            });
        }

        function getStatusClass(status) {
            switch (status.toLowerCase()) {
                case 'diajukan':
                    return 'bg-warning text-dark';
                case 'ditolak':
                    return 'bg-danger';
                case 'diterima':
                    return 'bg-success';
                case 'dibatalkan':
                    return 'bg-secondary';
                default:
                    return 'bg-light text-dark';
            }
        }

        document.getElementById('formResetPassword').addEventListener('submit', async function(e) {
            e.preventDefault();

            const email = document.getElementById('resetUserEmail').value;
            const newPassword = document.getElementById('newPassword').value;

            try {
                const response = await fetch(`${apiUrl}/admin/reset-password`, {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json',
                        'Authorization': `Bearer ${token}`,
                        'Accept': 'application/json',
                    },
                    body: JSON.stringify({
                        email,
                        password: newPassword
                    })
                });

                const data = await response.json();

                if (response.ok) {
                    alert('Password berhasil direset!');
                    document.getElementById('formResetPassword').reset();
                } else {
                    alert('Gagal reset password: ' + (data.message || 'Terjadi kesalahan.'));
                }
            } catch (error) {
                alert('Terjadi error: ' + error.message);
            }
        });

   document.getElementById('logoutBtn').addEventListener('click', async function() {
            const token = localStorage.getItem('token');

            await fetch(`${apiUrl}/logout`, {
                method: 'POST',
                headers: {
                    'Authorization': `Bearer ${token}`,
                    'Accept': 'application/json'
                }
            });

            localStorage.removeItem('token');
            localStorage.removeItem('user_id');

            window.location.href = '/'; 
        });

        loadIzin();
        loadUser();