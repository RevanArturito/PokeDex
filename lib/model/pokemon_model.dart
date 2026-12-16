class PokemonModel {
  final String name;
  final String detailUrl;

  const PokemonModel({required this.name, required this.detailUrl});

  factory PokemonModel.fromJson(Map<String, dynamic> jsonData) {
    return PokemonModel(
      name: jsonData['name'] as String,
      detailUrl: jsonData['url'] as String,
    );
  }
}
