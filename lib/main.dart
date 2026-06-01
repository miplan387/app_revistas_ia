import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:app_revistas_ia/biblioteca_screen.dart';
import 'package:app_revistas_ia/chatbot_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyDv4ITVGhftqundG_GDyO_ne3EWp7WvkFY",
      authDomain: "app-revistas-ia.firebaseapp.com",
      projectId: "app-revistas-ia",
      storageBucket: "app-revistas-ia.firebasestorage.app",
      messagingSenderId: "684790908973",
      appId: "1:684790908973:web:87b86550f9f3e7280d90a4",
    ),
  );
  
  runApp(const BibliotecaIARevistasApp());
}

class BibliotecaIARevistasApp extends StatelessWidget {
  const BibliotecaIARevistasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Biblioteca de Revistas IA',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF121212),
      ),
      home: const MenuInicioScreen(),
    );
  }
}

class MenuInicioScreen extends StatelessWidget {
  const MenuInicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Panel de Control - Revistas IA'),
        backgroundColor: const Color(0xFF1E1E1E),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Seleccione un Módulo',
                style: TextStyle(
                  fontSize: 24.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0D47A1),
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
                  minimumSize: const Size(280, 60),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                icon: const Icon(Icons.menu_book, color: Colors.white),
                label: const Text('Biblioteca de Revistas', style: TextStyle(fontSize: 18, color: Colors.white)),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const BibliotecaScreen()),
                  );
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0097A7),
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
                  minimumSize: const Size(280, 60),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                icon: const Icon(Icons.chat, color: Colors.white),
                label: const Text('Chatbot IA Ingeniero', style: TextStyle(fontSize: 18, color: Colors.white)),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ChatBotScreen()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
