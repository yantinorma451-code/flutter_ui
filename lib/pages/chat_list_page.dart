import 'package:flutter/material.dart';
import 'chat_room_page.dart';
// 1. Import widget custom yang berada di folder berbeda
import '../widgets/chat_item_tile.dart';

class ChatListPage extends StatefulWidget {
  const ChatListPage({super.key});

  @override
  State<ChatListPage> createState() => _ChatListPageState();
}

class _ChatListPageState extends State<ChatListPage> {
  int _selectedIndex = 2; // Default ke "Chat" (indeks ke-2)

  // Data tiruan (Dummy Data) agar kode di ListView lebih rapi
  final List<Map<String, String>> chatData = [
    {"name": "Keluarga", "message": "Mama: Iya", "time": "10.30"},
    {"name": "Tante", "message": "Udah Makan?", "time": "10.35"},
    {"name": "Maya", "message": "Oke", "time": "10.36"},
  ];

  @override
  Widget build(BuildContext context) {
    // Membungkus dengan DefaultTabController agar TabBar di atas bisa berfungsi (3 pilihan tab)
    return DefaultTabController(
      length: 3,
      initialIndex:
          0, // Mengatur agar pertama kali dibuka langsung memunculkan halaman Chats
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "WhatsApp",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          backgroundColor: Colors.teal,
          // Icon aksi di pojok kanan atas AppBar
          actions: [
            IconButton(
              icon: const Icon(Icons.camera_alt_outlined, color: Colors.white),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.search, color: Colors.white),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.more_vert, color: Colors.white),
              onPressed: () {},
            ),
          ],
          // BAGIAN UTAMA YANG DITAMBAHKAN (Tab bagian atas):
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            tabs: [
              Tab(text: "Chats"),
              Tab(text: "Status"),
              Tab(text: "Panggilan"),
            ],
          ),
        ),
        // Menggunakan TabBarView sebagai wadah dari isi masing-masing Tab di atas
        body: TabBarView(
          children: [
            // Isi Konten untuk Tab ke-1: "Chats"
            ListView.separated(
              itemCount: chatData.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final chat = chatData[index];

                return ChatItemTile(
                  name: chat["name"]!,
                  message: chat["message"]!,
                  time: chat["time"]!,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ChatRoomPage(),
                      ),
                    );
                  },
                );
              },
            ),
            // Isi Konten untuk Tab ke-2: "Status"
            const Center(child: Text("Halaman Status")),
            // Isi Konten untuk Tab ke-3: "Panggilan"
            const Center(child: Text("Halaman Panggilan")),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          backgroundColor: Colors.teal,
          child: const Icon(Icons.add, color: Colors.white),
        ),
        // Bagian bawah yang sudah Anda miliki sebelumnya
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: _selectedIndex,
          selectedItemColor: Colors.teal,
          unselectedItemColor: Colors.grey,
          onTap: (index) => setState(() => _selectedIndex = index),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(
              icon: Icon(Icons.stacked_line_chart),
              label: "Status",
            ),
            BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Chat"),
            BottomNavigationBarItem(icon: Icon(Icons.call), label: "Panggilan"),
            BottomNavigationBarItem(
              icon: Icon(Icons.more_horiz),
              label: "More",
            ),
          ],
        ),
      ),
    );
  }
}
