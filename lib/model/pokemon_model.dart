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

class PokemonListResponse {
  final int count;
  final String? next;
  final String? previous;
  final List<PokemonModel> results;

  const PokemonListResponse({
    required this.count,
    required this.next,
    required this.previous,
    required this.results,
  });

  factory PokemonListResponse.fromJson(Map<String, dynamic> jsonData) {
    final items = jsonData['results'] as List<dynamic>;

    return PokemonListResponse(
      count: jsonData['count'] as int,
      next: jsonData['next'] as String?,
      previous: jsonData['previous'] as String?,
      results: [
        for (final item in items)
          PokemonModel.fromJson(item as Map<String, dynamic>),
      ],
    );
  }
}
