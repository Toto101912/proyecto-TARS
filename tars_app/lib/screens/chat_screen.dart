import 'package:flutter/material.dart';
import 'dart:ui';
import '../models/message_model.dart';
import '../services/chat_service.dart';
import '../widgets/chat_bubble.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> with TickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final ChatService _chatService = ChatService();
  final List<Message> _messages = [];
  bool _isTyping = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF050505),
      body: Stack(
        children: [
          // 1. Fondo de Rejilla Tecnológica
          const TechGridBackground(),

          SafeArea(
            child: Column(
              children: [
                _buildAdvancedHeader(),
                _buildTelemetryBar(),

                Expanded(
                  child: ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    itemCount: _messages.length,
                    itemBuilder: (_, index) => ChatBubble(message: _messages[index]),
                  ),
                ),

                if (_isTyping) _buildAdvancedLoading(),
                _buildModernInput(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAdvancedHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("TARS OS", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900, letterSpacing: 2)),
              Text("KERNEL: LLAMA-3.3-V70B", style: TextStyle(color: Colors.cyanAccent.withOpacity(0.6), fontSize: 10, letterSpacing: 1.5)),
            ],
          ),
          const Icon(Icons.blur_on, color: Colors.cyanAccent, size: 30),
        ],
      ),
    );
  }

  Widget _buildTelemetryBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _dataPoint("MEM", "98%"),
          _dataPoint("SYNC", "LIVE"),
          _dataPoint("LAT", "24ms"),
        ],
      ),
    );
  }

  Widget _dataPoint(String label, String value) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.white38, fontSize: 9)),
        Text(value, style: const TextStyle(color: Colors.cyanAccent, fontSize: 12, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildAdvancedLoading() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          const SizedBox(width: 15, height: 15, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.cyanAccent)),
          const SizedBox(width: 15),
          Text("PROCESANDO ENLACE NEURAL...", style: TextStyle(color: Colors.cyanAccent.withOpacity(0.5), fontSize: 10, letterSpacing: 2)),
        ],
      ),
    );
  }

  Widget _buildModernInput() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              style: const TextStyle(color: Colors.white, fontSize: 15),
              decoration: const InputDecoration(hintText: "Enviar comando...", hintStyle: TextStyle(color: Colors.white24), border: InputBorder.none),
              onSubmitted: (_) => _sendMessage(),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.arrow_upward, color: Colors.cyanAccent),
            onPressed: _sendMessage,
          ),
        ],
      ),
    );
  }

  // Lógica de envío simplificada para el ejemplo
  void _sendMessage() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() { _messages.add(Message(text: text, isUser: true)); _isTyping = true; });
    _controller.clear();
    try {
      final reply = await _chatService.sendMessage(text);
      setState(() { _messages.add(Message(text: reply, isUser: false)); _isTyping = false; });
    } catch (e) {
      setState(() { _isTyping = false; });
    }
  }
}

// --- FONTO TECNOLÓGICO PERSONALIZADO ---
class TechGridBackground extends StatelessWidget {
  const TechGridBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: GridPainter(),
      child: Container(),
    );
  }
}

class GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.cyanAccent.withOpacity(0.05)
      ..strokeWidth = 0.5;

    for (double i = 0; i < size.width; i += 30) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }
    for (double i = 0; i < size.height; i += 30) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}