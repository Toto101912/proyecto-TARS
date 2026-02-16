import 'dart:convert';
import 'package:http/http.dart' as http;

class ChatService {
  final String _baseUrl = "http://192.168.0.100:8000/hablar";

  Future<String> sendMessage(String message) async {
    final response = await http.post(
      Uri.parse(_baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "mensaje": message,
        "humor": 70,
        "honestidad": 100,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['respuesta_tars']; // 🔥 SOLO ESTO
    } else {
      throw Exception("Error del servidor");
    }
  }
}

