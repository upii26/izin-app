        document.getElementById('filterIzin').addEventListener('change', function() {
            const selected = this.value.toLowerCase();
            const rows = document.querySelectorAll('#tabelIzin tbody tr');

            rows.forEach(row => {
                const statusCell = row.querySelector('td:nth-child(9)');
                const statusText = statusCell ? statusCell.textContent.trim().toLowerCase() : '';

                const showRow = (selected === 'all') || (statusText === selected);
                row.style.display = showRow ? '' : 'none';
            });
        });

        const token = localStorage.getItem('token');
        const apiUrl = 'http://127.0.0.1:8000/api';

        async function loadIzin() {
            const res = await fetch(`${apiUrl}/izin/all`, {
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
                    <td>
                        <button class="btn btn-sm btn-danger me-1" onclick="konfirmasi(${izin.id})">Konfirmasi</button>
                    </td>
                </tr>
            `;
            });
        }

        async function loadUser() {
            const res = await fetch(`${apiUrl}/verifikator/users`, {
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
                    <td>${user.id_verified_at??'-'}</td>
                    <td>
                       <button class="btn btn-sm btn-danger me-1" onclick="aktifasi(${user.id})">Aktifasi</button>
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

        const modalEl = document.getElementById('modalKonfirmasi');
        const bsModal = new bootstrap.Modal(modalEl);

        function konfirmasi(id) {
            document.getElementById('izinId').value = id;
            document.getElementById('komentar').value = '';
            document.getElementById('status').value = 'diterima';
            bsModal.show();
        }

        document.getElementById('formKonfirmasi').addEventListener('submit', async function(e) {
            e.preventDefault();

            const id = document.getElementById('izinId').value;
            const komentar = document.getElementById('komentar').value;
            const status = document.getElementById('status').value;

            const res = await fetch(`${apiUrl}/verifikator/izin/${id}`, {
                method: 'PATCH',
                headers: {
                    'Authorization': `Bearer ${token}`,
                    'Content-Type': 'application/json',
                    'Accept': 'application/json'
                },
                body: JSON.stringify({
                    komentar,
                    status
                })
            });

            if (res.ok) {
                alert('Izin berhasil dikonfirmasi');
                bsModal.hide();
                loadIzin();
            } else {
                const data = await res.json();
                alert(data.message || 'Terjadi kesalahan');
            }
        });

        async function aktifasi(userId) {
            if (!confirm('Aktifkan user ini?')) return;

            const res = await fetch(`${apiUrl}/verifikator/aktifasi/${userId}`, {
                method: 'PATCH',
                headers: {
                    'Authorization': `Bearer ${token}`,
                    'Accept': 'application/json'
                }
            });

            const data = await res.json();
            alert(data.message);
            loadUser(); 
        }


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