# Praktikum Sistem Operasi - Pertemuan 8
**Topik:** Pemrograman Script Shell Bash (Bagian 1)  
**Nama:** Nik Isa bin Nik Hazim  
**NIM:** 03041382631180  
**Program Studi:** Teknik Komputer - Fakultas Ilmu Komputer, Universitas Sriwijaya  

---

## Tugas 1: Pengolahan Parameter Command-Line (`myprog.sh`)

### Deskripsi
Program `myprog.sh` menggunakan struktur pemilihan `case ... esac` untuk memvalidasi parameter pertama (`$1`) yang diberikan saat skrip dijalankan. Skrip menerima input `start`, `stop`, `status`, `restart`, dan `reload`. Jika parameter di luar daftar tersebut atau kosong, skrip menampilkan pesan kesalahan penggunaan (*usage error*).

### Kode Program (`myprog.sh`)
```bash
#!/bin/bash
case "$1" in
    start)
        echo "Ini adalah start"
        ;;
    stop)
        echo "Ini adalah stop"
        ;;
    status)
        echo "Ini adalah status"
        ;;
    restart)
        echo "Ini adalah restart"
        ;;
    reload)
        echo "Ini adalah reload"
        ;;
    *)
        echo "Usage: $0 {start|stop|restart|reload|status}"
        exit 1
        ;;
esac
exit 0
```

### Hasil Eksekusi
- `./myprog.sh start` -> `Ini adalah start`
- `./myprog.sh stop` -> `Ini adalah stop`
- `./myprog.sh status` -> `Ini adalah status`
- `./myprog.sh restart` -> `Ini adalah restart`
- `./myprog.sh reload` -> `Ini adalah reload`
- `./myprog.sh invalid` -> `Usage: ./myprog.sh {start|stop|restart|reload|status}`

### Screenshot Tugas 1
<p><img width="457" height="51" alt="1" src="https://github.com/user-attachments/assets/34979ac0-4517-4069-8b84-d6a2b5807558" /></p>
<p><img width="757" height="582" alt="2" src="https://github.com/user-attachments/assets/aaca95db-2518-4a2c-b8f8-9601769dcdbe" /></p>
<p><img width="697" height="301" alt="3" src="https://github.com/user-attachments/assets/393ce791-5a65-45ed-a7ef-4ab9987a35c7" /></p>

---

## Tugas 2: Fungsi Konfirmasi Interaktif (`confirm.sh` & `testp.sh`)

### Deskripsi
- **`confirm.sh`**: Mendefinisikan fungsi `confirm()` menggunakan variabel lokal (`local`), loop tak terbatas (`while :`), serta konversi huruf kecil ke huruf kapital dengan `tr`. Fungsi mengembalikan status kode (`return`) `0` untuk **Yes** (termasuk input kosong/Enter), `1` untuk **No**, dan `2` untuk **Continue**.
- **`testp.sh`**: Memuat fungsi dari `confirm.sh` menggunakan `. ./confirm.sh`, memanggil `confirm`, menyimpan nilai exit status `$?` ke variabel `HASIL`, lalu mengevaluasinya dengan struktur percabangan `if - elif - else`.

### Hasil Eksekusi (`./testp.sh`)
- Input `Y` atau `y` (atau Enter) -> `Jawaban YES OK`
- Input `N` atau `n` -> `Jawaban NO`
- Input `C` atau `c` -> `Jawaban CONTINUE`

### Screenshot Tugas 2
<p><img width="228" height="18" alt="4" src="https://github.com/user-attachments/assets/ff95ed85-e787-4138-8647-53a7d4479bdb" /></p>
<p><img width="680" height="592" alt="5" src="https://github.com/user-attachments/assets/3eb0424d-646e-47cf-bf4e-dcf2ccc8935e" /></p>
<p><img width="200" height="20" alt="6" src="https://github.com/user-attachments/assets/12f94986-8af3-4e07-9bec-6dd5410b4905" /></p>
<p><img width="412" height="393" alt="7" src="https://github.com/user-attachments/assets/e821e801-5e60-4fbc-b50b-ec79122117af" /></p>
<p><img width="397" height="280" alt="8" src="https://github.com/user-attachments/assets/54d4bb4f-98ce-4ef0-a7ee-8f057342e772" /></p>
