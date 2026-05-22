# 🏍️ UTS Pemrograman Mobile - Aplikasi "Rombongan Curug"

Halo Pak/Bu Dosen! 👋 Selamat datang di repository project UTS Pemrograman Mobile buatan **Rizky Bagja N & Muhammad Rafi**.

Ini bukan sekadar aplikasi nampilin data biasa lho, tapi kita bikin semacam sistem manajemen rombongan touring (tema "Rombongan Curug"). Biar nggak ngebosenin dan *use-case*-nya kerasa nyata di kehidupan sehari-hari anak motor! 🛠️

## 🔥 Apa Aja Fitur Keren di Sini?
Aplikasi ini sudah **terintegrasi 100% dengan API JSONPlaceholder**. Kalo di Postman kita cuma lihat teks JSON yang bikin pusing, di sini datanya udah kita olah jadi UI yang *eye-catching* dan elegan dengan tema *Dark Mode + Orange Accent*.

Kita pakai semua endpoint yang ada di JSONPlaceholder dan kita "sulap" jadi fitur-fitur aplikasi touring:
1. **Daftar Peserta (`/users`)** 👉 Menampilkan daftar peserta touring. Di sini kita bisa lakuin **GET, POST, PUT, DELETE** persis kayak di Postman. Kalo mau nambah anggota atau coret anggota yang nggak jadi ikut, bisa banget!
2. **Jurnal Perjalanan (`/posts`)** 👉 Nampilin jurnal atau pengumuman dari leader (Koordinator) selama di jalan.
3. **Diskusi Rombongan (`/comments`)** 👉 Forum mini buat para anggota ngobrol atau ngasih feedback.
4. **Album Dokumentasi (`/albums`)** 👉 List album foto-foto perjalanan.
5. **Galeri Foto (`/photos`)** 👉 Tampilannya sengaja kita bikin jadi bentuk *grid* layaknya galeri di HP, nampilin thumbnail foto anak-anak rombongan.
6. **Checklist Persiapan (`/todos`)** 👉 List barang bawaan. Kalo udah disiapin, bisa di-ceklis (dicoret).

## 🚀 Cara Menjalankan (Buat Dosen yang Mau Ngetes)
Gampang banget pak/bu:
1. Buka folder project ini di terminal (atau VS Code).
2. Ketik perintah maut mahasiswa: `flutter pub get` (buat narik package HTTP-nya).
3. Terus tinggal gas jalanin: `flutter run`. Bisa di emulator Android, Windows Desktop, atau di Google Chrome (Web). Bebas!

## 💡 Kenapa Harus Nilai A? (Canda Pak 😂)
- Udah ada **State Management** bawaan yang rapi.
- Udah nge-*handle* **HTTP Request** secara komplit (nggak cuma GET doang, tapi POST, PUT, DELETE juga ada dialog loading-nya!).
- UI/UX diperhatiin banget. Ada menu samping (Drawer), ada tombol *back* biar navigasi gampang, dan *pull-to-refresh* (kalo ditarik layarnya, dia bakal nge-fetch API ulang).
- Kodingannya *clean* dan dipisah-pisah per komponen (`pages`, `models`, `services`, `widgets`).

Terima kasih sudah ngecek project kita! Semoga aplikasinya berjalan mulus dan nilai UTS kita juga mulus. Amin! 🤲✨
