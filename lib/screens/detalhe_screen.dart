
import 'package:flutter/material.dart';
import '../models/personagem.dart';

class DetalheScreen extends StatelessWidget {
  final Personagem personagem;

  const DetalheScreen({
    super.key,
    required this.personagem,
  });

  static const Color azulFundo = Color(0xFF101B35);
  static const Color laranja = Color(0xFFFF8C1A);
  static const Color azulCard = Color(0xFF1B2B4A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: azulFundo,
      appBar: AppBar(
        backgroundColor: azulFundo,
        title: const Text(
          'DETALHES',
          style: TextStyle(
            color: laranja,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            if (personagem.image.isNotEmpty)
              Image.network(
                personagem.image,
                height: 280,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.person,
                  color: Colors.white54,
                  size: 150,
                ),
              )
            else
              const Icon(
                Icons.person,
                color: Colors.white54,
                size: 150,
              ),

            const SizedBox(height: 20),

            Text(
              personagem.name,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: laranja,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            _informacao('ID', personagem.id.toString()),
            _informacao('Raça', personagem.race),
            _informacao('Gênero', personagem.gender),
            _informacao('Ki', personagem.ki),
          ],
        ),
      ),
    );
  }

  Widget _informacao(String titulo, String valor) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: azulCard,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titulo.toUpperCase(),
            style: const TextStyle(
              color: laranja,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            valor,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 17,
            ),
          ),
        ],
      ),
    );
  }
}
