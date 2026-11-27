
import 'package:flutter/material.dart';
import '../models/personagem.dart';
import '../services/api_service.dart';
import 'detalhe_screen.dart';

class ListaScreen extends StatefulWidget {
  const ListaScreen({super.key});

  @override
  State<ListaScreen> createState() => _ListaScreenState();
}

class _ListaScreenState extends State<ListaScreen> {
  static const Color azulFundo = Color(0xFF101B35);
  static const Color laranja = Color(0xFFFF8C1A);
  static const Color azulCard = Color(0xFF1B2B4A);

  final ApiService apiService = ApiService();
  final TextEditingController pesquisaController =
  TextEditingController();

  late Future<List<Personagem>> futurePersonagens;

  String textoPesquisa = '';

  @override
  void initState() {
    super.initState();
    futurePersonagens = apiService.buscarPersonagens();
  }

  @override
  void dispose() {
    pesquisaController.dispose();
    super.dispose();
  }

  void atualizarLista() {
    setState(() {
      futurePersonagens = apiService.buscarPersonagens();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: azulFundo,
      appBar: AppBar(
        backgroundColor: azulFundo,
        elevation: 0,
        title: const Text(
          'DRAGON BALL',
          style: TextStyle(
            color: laranja,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        actions: [
          IconButton(
            onPressed: atualizarLista,
            icon: const Icon(Icons.refresh, color: laranja),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Explore o universo',
              style: TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Conheça os guerreiros de Dragon Ball',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 24),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: azulCard,
                borderRadius: BorderRadius.circular(14),
              ),
              child: TextField(
                controller: pesquisaController,
                style: const TextStyle(color: Colors.white),
                onChanged: (valor) {
                  setState(() {
                    textoPesquisa = valor;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Buscar personagem...',
                  hintStyle: const TextStyle(color: Colors.white54),
                  icon: const Icon(Icons.search, color: laranja),
                  border: InputBorder.none,
                  suffixIcon: textoPesquisa.isNotEmpty
                      ? IconButton(
                    onPressed: () {
                      pesquisaController.clear();
                      setState(() {
                        textoPesquisa = '';
                      });
                    },
                    icon: const Icon(
                      Icons.close,
                      color: Colors.white54,
                    ),
                  )
                      : null,
                ),
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'PERSONAGENS',
              style: TextStyle(
                color: laranja,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),

            const SizedBox(height: 16),

            Expanded(
              child: FutureBuilder<List<Personagem>>(
                future: futurePersonagens,
                builder: (context, snapshot) {
                  if (snapshot.connectionState ==
                      ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: laranja,
                      ),
                    );
                  }

                  if (snapshot.hasError) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.error_outline,
                            color: laranja,
                            size: 45,
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Não foi possível carregar os personagens.',
                            style: TextStyle(color: Colors.white),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: atualizarLista,
                            child: const Text('Tentar novamente'),
                          ),
                        ],
                      ),
                    );
                  }

                  final personagens = snapshot.data ?? [];

                  final personagensFiltrados =
                  personagens.where((personagem) {
                    final nome = personagem.name.toLowerCase();
                    final raca = personagem.race.toLowerCase();
                    final pesquisa = textoPesquisa.toLowerCase().trim();

                    return nome.contains(pesquisa) ||
                        raca.contains(pesquisa);
                  }).toList();

                  if (personagensFiltrados.isEmpty) {
                    return const Center(
                      child: Text(
                        'Nenhum personagem encontrado.',
                        style: TextStyle(color: Colors.white),
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: personagensFiltrados.length,
                    itemBuilder: (context, index) {
                      final personagem = personagensFiltrados[index];

                      return InkWell(
                        borderRadius: BorderRadius.circular(18),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DetalheScreen(
                                personagem: personagem,
                              ),
                            ),
                          );
                        },
                        child: Container(
                          height: 145,
                          margin: const EdgeInsets.only(bottom: 14),
                          decoration: BoxDecoration(
                            color: azulCard,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: laranja.withValues(alpha: 0.35),
                            ),
                          ),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius:
                                const BorderRadius.horizontal(
                                  left: Radius.circular(18),
                                ),
                                child: SizedBox(
                                  width: 115,
                                  height: 145,
                                  child: personagem.image.isNotEmpty
                                      ? Image.network(
                                    personagem.image,
                                    fit: BoxFit.contain,
                                    errorBuilder: (_, __, ___) =>
                                    const Icon(
                                      Icons.person,
                                      color: Colors.white54,
                                      size: 55,
                                    ),
                                  )
                                      : const Icon(
                                    Icons.person,
                                    color: Colors.white54,
                                    size: 55,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 12,
                                  ),
                                  child: Column(
                                    mainAxisAlignment:
                                    MainAxisAlignment.center,
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        personagem.name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        personagem.race,
                                        style: const TextStyle(
                                          color: laranja,
                                          fontSize: 14,
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                      Text(
                                        personagem.gender,
                                        style: const TextStyle(
                                          color: Colors.white70,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const Padding(
                                padding: EdgeInsets.only(right: 12),
                                child: Icon(
                                  Icons.arrow_forward_ios,
                                  color: laranja,
                                  size: 18,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}


