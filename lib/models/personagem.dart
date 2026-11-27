
class Personagem {
  final int id;
  final String name;
  final String image;
  final String race;
  final String gender;
  final String ki;

  Personagem({
    required this.id,
    required this.name,
    required this.image,
    required this.race,
    required this.gender,
    required this.ki,
  });

  factory Personagem.fromJson(Map<String, dynamic> json) {
    return Personagem(
      id: (json['id'] as num).toInt(),
      name: json['name']?.toString() ?? 'Não informado',
      image: json['image']?.toString() ?? '',
      race: json['race']?.toString() ?? 'Não informado',
      gender: json['gender']?.toString() ?? 'Não informado',
      ki: json['ki']?.toString() ?? 'Não informado',
    );
  }
}
