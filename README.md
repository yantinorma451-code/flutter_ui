# Tugas UI/UX Flutter - WhatsApp Replikasi

## Identitas
- *Nama:* Nor Mayanti
- *NIM:* 2455201110018
- *Pilihan:* A

## Deskripsi Singkat
Aplikasi ini merupakan replikasi antarmuka WhatsApp yang terdiri dari halaman Daftar Chat (Chat List) dan halaman Percakapan (Chat Room).

## Widget yang Digunakan
- *Scaffold:* Kerangka utama setiap halaman.
- *ListView.separated:* Untuk menampilkan daftar chat dengan garis pemisah yang rapi.
- *ListTile:* Komponen untuk menampilkan info kontak (foto, nama, pesan, waktu).
- *FloatingActionButton:* Tombol aksi untuk membuat chat baru.
- *Card & Align:* Untuk membentuk balon pesan (chat bubble) di Chat Room.
- *TextField:* Untuk kolom input pesan pengguna.

## Screenshot
![Hasil UI](screenshot/hasil_ui.png)

## Wireframe
![Wireframe](wireframe/wirefrane_foto.jpeg)

## Kesulitan yang Ditemui
Kesulitan utama adalah mengatur tata letak (layout) chat room agar input field tetap di bawah saat keyboard muncul. Hal ini diatasi dengan menggunakan widget Expanded pada list chat.