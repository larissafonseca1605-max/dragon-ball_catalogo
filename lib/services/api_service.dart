
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/personagem.dart';

class ApiService {
  static const String url =
      'https://dragonball-api.com/api/characters?limit=10';

  Future<List<Personagem>> buscarPersonagens() async {
    final resposta = await http.get(Uri.parse(url));

    if (resposta.statusCode == 200) {
      final dados = jsonDecode(resposta.body);

      final List items = dados['items'];

      return items.map((item) {
        return Personagem.fromJson(item);
      }).toList();
    } else {
      throw Exception('Falha ao carregar personagens');
    }
  }
}
