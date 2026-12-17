class PokemonDetailModel {
  final int id;
  final String name;
  final int? height;
  final int? weight;
  final List<String> types;
  final List<PokemonAbility> abilities;
  final List<PokemonStat> stats;

  const PokemonDetailModel({
    required this.id,
    required this.name,
    required this.height,
    required this.weight,
    required this.types,
    required this.abilities,
    required this.stats,
  });

  factory PokemonDetailModel.fromJson(Map<String, dynamic> json) {
    final types = json['types'] as List<dynamic>;
    final abilities = json['abilities'] as List<dynamic>;
    final stats = json['stats'] as List<dynamic>;

    return PokemonDetailModel(
      id: json['id'] as int,
      name: json['name'] as String,
      height: json['height'] as int?,
      weight: json['weight'] as int?,
      types: [
        for (final type in types)
          (type['type'] as Map<String, dynamic>)['name'] as String,
      ],
      abilities: [
        for (final ability in abilities)
          PokemonAbility.fromJson(ability as Map<String, dynamic>),
      ],
      stats: [
        for (final stat in stats)
          PokemonStat.fromJson(stat as Map<String, dynamic>),
      ],
    );
  }
}

class PokemonAbility {
  final String name;
  final bool isHidden;

  const PokemonAbility({required this.name, required this.isHidden});

  factory PokemonAbility.fromJson(Map<String, dynamic> json) {
    final ability = json['ability'] as Map<String, dynamic>;
    return PokemonAbility(
      name: ability['name'] as String,
      isHidden: json['is_hidden'] as bool,
    );
  }
}

class PokemonStat {
  final String name;
  final int baseStat;

  const PokemonStat({required this.name, required this.baseStat});

  factory PokemonStat.fromJson(Map<String, dynamic> json) {
    final stat = json['stat'] as Map<String, dynamic>;
    return PokemonStat(
      name: stat['name'] as String,
      baseStat: json['base_stat'] as int,
    );
  }
}
