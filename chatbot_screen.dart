import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class ChatbotScreen extends StatefulWidget {
  const ChatbotScreen({super.key});

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<Map<String, dynamic>> _messages = [
    {
      "text": "¡Hola! Soy tu asistente de ingeniería Digibird. 🦅\n¿En qué circuito, componente vintage o proyecto de tus revistas te puedo ayudar hoy?",
      "isUser": false
    }
  ];
  bool _isLoading = false;

  // Cliente Dio configurado para la API de inferencia local de OpenClaw
  final Dio _dio = Dio(BaseOptions(
    baseUrl: 'http://127.0.0.1:18789/v1',
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 15),
  ));

  Future<void> _sendMessage() async {
    if (_messageController.text.trim().isEmpty) return;

    final String userQuery = _messageController.text.trim();
    _messageController.clear();

    // 1. Actualizar interfaz con el mensaje del usuario y activar indicador de carga
    setState(() {
      _messages.add({
        "text": userQuery,
        "isUser": true,
      });
      _isLoading = true;
    });

    // 2. Llamada real HTTP POST a la IA local
    try {
      final response = await _dio.post(
        '/chat/completions', // Endpoint estándar compatible
        data: {
          'model': 'ollama/gemma4:latest',
          'messages': [
            {
              'role': 'system',
              'content': 'Eres un asistente experto en ingeniería electrónica, microprocesadores clásicos y restauración analógica.'
            },
            {
              'role': 'user',
              'content': userQuery
            }
          ],
        },
        options: Options(contentType: 'application/json'),
      );

      // 3. Extraer la respuesta del JSON devuelto por OpenClaw
      final choices = response.data['choices'] as List;
      final String modelResponse = choices.isNotEmpty 
          ? choices[0]['message']['content'] 
          : "Error: No se recibió respuesta válida del modelo.";
      
      setState(() {
        _isLoading = false;
        _messages.add({
          "text": modelResponse,
          "isUser": false,
        });
      });
    } catch (e) {
      // 4. Captura de fallos en caso de que la red o el servicio respondan mal
      setState(() {
        _isLoading = false;
        _messages.add({
          "text": "🔴 ERROR: Falló la conexión con la API de inferencia. Verifica que OpenClaw esté corriendo. Detalle: $e",
          "isUser": false,
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('💬 Chatbot Ingeniero IA'),
        backgroundColor: const Color(0xFF1F1F1F),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                return Align(
                  alignment: message["isUser"] ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: message["isUser"] ? Colors.cyan[800] : const Color(0xFF2A2A2A),
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(16),
                        topRight: const Radius.circular(16),
                        bottomLeft: Radius.circular(message["isUser"] ? 16 : 0),
                        bottomRight: Radius.circular(message["isUser"] ? 0 : 16),
                      ),
                    ),
                    constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
                    child: Text(
                      message["text"],
                      style: const TextStyle(color: Colors.white, fontSize: 15),
                    ),
                  ),
                );
              },
            ),
          ),
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8.0),
              child: Center(
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2, color: Colors.cyanAccent),
                ),
              ),
            ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: const BoxDecoration(
              color: Color(0xFF1F1F1F),
              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      hintText: "Pregúntame sobre circuitos, válvulas, pines...",
                      hintStyle: TextStyle(color: Colors.grey),
                      border: InputBorder.none,
                    ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send_rounded, color: Colors.cyanAccent),
                  onPressed: _sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
