import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../bloc/pokemon_detail_bloc.dart';
import '../data/pokemon_detail_model.dart';

class PokemonDetailPage extends StatelessWidget {
  const PokemonDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Pokémon')),
      body: BlocBuilder<PokemonDetailBloc, PokemonDetailState>(
        builder: (context, state) => switch (state) {
          PokemonDetailInitial() || PokemonDetailLoadInProgress() =>
            const Center(child: CircularProgressIndicator()),
          PokemonDetailLoadFailure() => Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Gagal memuat detail Pokémon.'),
                TextButton(
                  onPressed: () {
                    BlocProvider.of<PokemonDetailBloc>(context)
                        .add(const PokemonDetailStarted());
                  },
                  child: const Text('Coba lagi'),
                ),
              ],
            ),
          ),
          PokemonDetailLoadSuccess(:final pokemon) => _PokemonDetailText(
            pokemon: pokemon,
          ),
        },
      ),
    );
  }
}

class _PokemonDetailText extends StatelessWidget {
  const _PokemonDetailText({required this.pokemon});

  final PokemonDetailModel pokemon;

  @override
  Widget build(BuildContext context) {
    final number = pokemon.id.toString().padLeft(3, '0');
    final types = pokemon.types.map(_displayName).join(', ');

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('#$number ${_displayName(pokemon.name)}'),
        Text('Tipe: $types'),
        Text('Tinggi: ${_measurement(pokemon.height, 'm')}'),
        Text('Berat: ${_measurement(pokemon.weight, 'kg')}'),
        const SizedBox(height: 16),
        const Text('Kemampuan'),
        for (final ability in pokemon.abilities)
          Text(
            '${_displayName(ability.name)}'
            '${ability.isHidden ? ' (tersembunyi)' : ''}',
          ),
        const SizedBox(height: 16),
        const Text('Stat dasar'),
        for (final stat in pokemon.stats)
          Text('${_displayName(stat.name)}: ${stat.baseStat}'),
      ],
    );
  }

  String _displayName(String name) {
    if (name == 'hp') return 'HP';

    return name
        .split('-')
        .map((part) => '${part[0].toUpperCase()}${part.substring(1)}')
        .join(' ');
  }

  String _measurement(int? value, String unit) {
    if (value == null) return 'Tidak tersedia';

    final formatted = (value / 10).toStringAsFixed(1).replaceAll('.', ',');
    return '$formatted $unit';
  }
}
