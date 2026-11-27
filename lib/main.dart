
import 'package:flutter/material.dart';
import 'screens/lista_screen.dart';

void main() {
  runApp(const DragonBallApp());
}

class DragonBallApp extends StatelessWidget {
  const DragonBallApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dragon Ball Catalogo',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF101B35),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF8C1A),
          brightness: Brightness.dark,
        ),
      ),
      home: const ListaScreen(),
    );
  }
}

