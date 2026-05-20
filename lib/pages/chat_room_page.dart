import 'package:flutter/material.dart';
// 1. Import widget custom yang baru saja dibuat
import '../widgets/chat_bubble.dart';

class ChatRoomPage extends StatelessWidget {
  const ChatRoomPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Maya", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.teal,
        iconTheme: const IconThemeData(
          color: Colors.white,
        ), // Membuat tombol back panah kiri berwarna putih
        // TAMBAHAN ICON DI SEBELAH KANAN APPBAR:
        actions: [
          IconButton(
            icon: const Icon(Icons.videocam, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.call, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(10),
              children: const [
                // 2. Gunakan widget custom secara berulang
                ChatBubble(text: "Halo", isMe: false),
                ChatBubble(text: "Hai", isMe: true),
                ChatBubble(text: "Salam kenal", isMe: false),

                Divider(
                  thickness: 2,
                ), // Tetap di page sebagai pemisah pesan baru

                ChatBubble(text: "Oke", isMe: true),
              ],
            ),
          ),

          // Bagian input teks bawah tetap di halaman karena mengontrol aksi halaman ini
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                const Icon(Icons.emoji_emotions_outlined),
                const Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Ketik Pesan Anda",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const Icon(Icons.camera_alt),
                IconButton(icon: const Icon(Icons.mic), onPressed: () {}),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
