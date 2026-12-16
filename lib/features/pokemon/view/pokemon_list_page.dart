import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../bloc/pokemon_list_bloc.dart';

class PokemonListPage extends StatelessWidget {
  const PokemonListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pokémon')),
      body: BlocBuilder<PokemonListBloc, PokemonListState>(
        builder: (context, state) => switch (state) {
          PokemonListInitial() || PokemonListLoadInProgress() => const Center(
            child: CircularProgressIndicator(),
          ),
          PokemonListLoadFailure() => Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Gagal memuat daftar Pokémon.'),
                TextButton(
                  onPressed: () {
                    BlocProvider.of<PokemonListBloc>(context)
                        .add(const PokemonListStarted());
                  },
                  child: const Text('Coba lagi'),
                ),
              ],
            ),
          ),
          PokemonListLoadSuccess(:final page) when page.results.isEmpty =>
            const Center(child: Text('Daftar Pokémon kosong.')),
          PokemonListLoadSuccess(:final page) => ListView.builder(
            itemCount: page.results.length,
            itemBuilder: (context, index) {
              final pokemon = page.results[index];

              return ListTile(
                title: Text('Name: ${pokemon.name}'),
                subtitle: Text('Detail URL: ${pokemon.detailUrl}'),
              );
            },
          ),
        },
      ),
    );
  }
}
