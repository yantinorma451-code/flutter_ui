import 'package:flutter/material.dart';

class ChatRoomPage extends StatelessWidget {
  const ChatRoomPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Maya"), backgroundColor: Colors.teal),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(10),
              children: const [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Card(
                    child: Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text("Halo"),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: Card(
                    color: Color(0xFFDCF8C6),
                    child: Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text("Hai"),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Card(
                    child: Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text("Salam kenal"),
                    ),
                  ),
                ),
                Divider(thickness: 2), // Divider percakapan baru
                Align(
                  alignment: Alignment.centerRight,
                  child: Card(
                    color: Color(0xFFDCF8C6),
                    child: Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text("Oke"),
                    ),
                  ),
                ),
              ],
            ),
          ),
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
