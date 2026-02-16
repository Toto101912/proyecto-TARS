import 'package:flutter/material.dart';

class TypingIndicator extends StatelessWidget {
  const TypingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        'TARS está escribiendo...',
        style: TextStyle(
          color: Colors.greenAccent,
          fontStyle: FontStyle.italic,
        ),
      ),
    );
  }
}
