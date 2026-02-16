import 'package:flutter/material.dart';
import 'package:tars_app/screens/chat_screen.dart';

void main() {
  runApp(const TarsApp());
}

class TarsApp extends StatelessWidget {
  const TarsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ChatScreen(),
    );
  }
}
