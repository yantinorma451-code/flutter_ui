# Tugas UI/UX Flutter – WhatsApp Replikasi

## Identitas
- **Nama:** Nor Mayanti
- **NIM:** 2455201110018
- **Pilihan:** A

## Deskripsi Singkat
Aplikasi ini merupakan replikasi antarmuka WhatsApp yang terdiri dari halaman Daftar Chat (Chat List Page) dan halaman Percakapan (Chat Room Page).

## Widget yang Digunakan
- **Scaffold:** Digunakan sebagai kerangka utama untuk mengatur struktur dasar halaman, termasuk menyediakan area untuk AppBar, Body, FloatingActionButton, dan BottomNavigationBar.
- **ListView.separated:** Digunakan di halaman Daftar Chat untuk menampilkan list percakapan secara efisien lengkap dengan garis pembatas (`Divider`) di antara setiap barisnya.
- **ListTile:** Komponen instan di dalam daftar chat untuk menata foto profil (`leading`), nama kontak (`title`), cuplikan pesan terakhir (`subtitle`), serta status waktu dan badge pesan (`trailing`).
- **FloatingActionButton:** Tombol bundar melayang di sudut kanan bawah halaman utama yang berfungsi sebagai shortcut aksi cepat untuk membuat chat baru.
- **Card & Align:** Kombinasi widget yang digunakan di dalam Chat Room untuk membungkus teks pesan sekaligus memosisikan balon chat (kiri untuk pesan masuk, kanan untuk pesan keluar).
- **TextField:** Digunakan sebagai kolom tempat pengguna mengetikkan pesan teks di bagian bawah Chat Room.
- **BottomNavigationBar:** Menu navigasi di bagian bawah layar untuk beralih antar menu utama aplikasi (Home, Status, Chat, Panggilan, dan More).

## Screenshot
![Hasil UI](screenshot/hasil_ui.jpeg)

## Wireframe
![Wireframe](wireframe/wirefrane_foto.jpeg)

## Kesulitan yang Ditemui
Kesulitan utama adalah mengatur tata letak (layout) ruang obrolan agar kolom input pesan selalu menetap rapi di bagian bawah layar tanpa merusak susunan pesan di atasnya saat keyboard perangkat muncul. Kendala ini berhasil diatasi dengan membungkus widget `ListView` menggunakan widget `Expanded` di dalam susunan `Column`.