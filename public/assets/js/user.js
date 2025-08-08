       const token = localStorage.getItem('token');
        const apiUrl = 'http://127.0.0.1:8000/api';

        async function loadIzin() {
            const res = await fetch(`${apiUrl}/izin/show`, {
                headers: {
                    'Authorization': `Bearer ${token}`,
                    'Accept': 'application/json'
                }
            });
            const data = await res.json();
            const tbody = document.querySelector('#tabelIzin tbody');
            tbody.innerHTML = '';
            (data.izin || []).forEach((izin, i) => {
                const disabled = izin.verifikator_id ? 'disabled' : '';
                tbody.innerHTML += `
                    <tr>
                        <td>${i + 1}</td>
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
                            <button class="btn btn-sm btn-danger me-1" onclick="hapusIzin(${izin.id})" ${disabled}>Hapus</button>
                <button class="btn btn-sm btn-warning me-1" onclick="updateIzin(${izin.id})" ${disabled}>Update</button>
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

        document.getElementById('formEditIzin').addEventListener('submit', async function(e) {
            e.preventDefault();

            const id = document.getElementById('editIzinId').value;
            const data = {
                judul: document.getElementById('editJudul').value,
                jenis: document.getElementById('editJenis').value,
                isi: document.getElementById('editIsi').value,
                tgl_diajukan: document.getElementById('edittgl').value,
                status: document.getElementById('editStatus').value
            };

            const res = await fetch(`${apiUrl}/izin/update/${id}`, {
                method: 'PUT',
                headers: {
                    'Authorization': `Bearer ${token}`,
                    'Content-Type': 'application/json',
                    'Accept': 'application/json'
                },
                body: JSON.stringify(data)
            });

            if (res.ok) {
                alert('Izin berhasil diperbarui!');
                const modal = bootstrap.Modal.getInstance(document.getElementById('modalEditIzin'));
                modal.hide();
                loadIzin();
            } else {
                const err = await res.json();
                alert('Gagal memperbarui izin:\n' + (err.message || 'Terjadi kesalahan.'));
            }
        });


        async function updateIzin(id) {
            const res = await fetch(`${apiUrl}/izin/detail/${id}`, {
                headers: {
                    'Authorization': `Bearer ${token}`,
                    'Accept': 'application/json'
                }
            });


            const izin = await res.json();

            document.getElementById('editIzinId').value = izin.id;
            document.getElementById('editJudul').value = izin.judul;
            document.getElementById('editJenis').value = izin.jenis_izin;
            document.getElementById('editIsi').value = izin.isi;
            document.getElementById('edittgl').value = izin.tgl_diajukan;
            document.getElementById('editStatus').value = izin.status;

            // Tampilkan modal
            const modal = new bootstrap.Modal(document.getElementById('modalEditIzin'));
            modal.show();
        }


        document.getElementById('izinForm').addEventListener('submit', async function(e) {
            e.preventDefault();
            const judul = document.getElementById('judul').value;
            const jenis = document.getElementById('jenis').value;
            const tgl = document.getElementById('tgl').value;
            const keterangan = document.getElementById('keterangan').value;
            const res = await fetch(`${apiUrl}/izin/ajukan`, {
                method: 'POST',
                headers: {
                    'Authorization': `Bearer ${token}`,
                    'Content-Type': 'application/json',
                    'Accept': 'application/json'
                },
                body: JSON.stringify({
                    jenis,
                    keterangan,
                    judul,
                    tgl
                })
            });
            if (res.ok) {
                alert('Izin berhasil diajukan!');
                this.reset();
                loadIzin();
            }
        });

        async function hapusIzin(id) {
            if (!confirm('Yakin ingin menghapus izin ini?')) return;
            await fetch(`${apiUrl}/izin/cancel/${id}`, {
                method: 'DELETE',
                headers: {
                    'Authorization': `Bearer ${token}`,
                    'Accept': 'application/json'
                }
            });
            loadIzin();
        }

        document.getElementById('passwordForm').addEventListener('submit', async function(e) {
            e.preventDefault();
            const password = document.getElementById('newPassword').value;

            try {
                const res = await fetch(`${apiUrl}/user/update-password`, {
                    method: 'PATCH',
                    headers: {
                        'Authorization': `Bearer ${token}`,
                        'Content-Type': 'application/json',
                        'Accept': 'application/json'
                    },
                    body: JSON.stringify({
                        password
                    })
                });

                const data = await res.json();

                if (res.ok) {
                    alert('Password berhasil diubah');
                    this.reset();
                } else {
                    console.error(data);
                    alert(`Gagal mengubah password: ${data.message || 'Lihat console untuk detail'}`);
                }
            } catch (err) {
                console.error('Fetch error:', err);
                alert('Terjadi error saat mengubah password');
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