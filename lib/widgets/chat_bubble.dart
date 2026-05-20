import 'package:flutter/material.dart';

class ChatBubble extends StatelessWidget {
  final String text;
  final bool isMe;

  const ChatBubble({super.key, required this.text, required this.isMe});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Card(
        color: isMe ? const Color(0xFFDCF8C6) : Colors.white,
        child: Padding(padding: const EdgeInsets.all(8.0), child: Text(text)),
      ),
    );
  }
}
