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
* `./myprog.sh start` -> `Ini adalah start`
* `./myprog.sh stop` -> `Ini adalah stop`
* `./myprog.sh status` -> `Ini adalah status`
* `./myprog.sh restart` -> `Ini adalah restart`
* `./myprog.sh reload` -> `Ini adalah reload`
* `./myprog.sh invalid` -> `Usage: ./myprog.sh {start|stop|restart|reload|status}`

---

## Tugas 2: Fungsi Konfirmasi Interaktif (`confirm.sh` & `testp.sh`)

### Deskripsi
* **`confirm.sh`**: Mendefinisikan fungsi `confirm()` menggunakan variabel lokal (`local`), loop tak terbatas (`while :`), serta konversi huruf kecil ke huruf kapital dengan `tr`. Fungsi mengembalikan status kode (`return`) `0` untuk **Yes** (termasuk input kosong/Enter), `1` untuk **No**, dan `2` untuk **Continue**.
* **`testp.sh`**: Memuat fungsi dari `confirm.sh` menggunakan `. ./confirm.sh`, memanggil `confirm`, menyimpan nilai exit status `$?` ke variabel `HASIL`, lalu mengevaluasinya dengan struktur percabangan `if - elif - else`.

### Hasil Eksekusi (`./testp.sh`)
* Input `Y` atau `y` (atau Enter) -> `Jawaban YES OK`
* Input `N` atau `n` -> `Jawaban NO`
* Input `C` atau `c` -> `Jawaban CONTINUE`
