import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokedex/components/pokemon_list_item.dart';
import 'package:pokedex/constants/app_colors.dart';
import 'package:pokedex/constants/app_text_styles.dart';
import 'package:pokedex/features/detail/bloc/pokemon_detail_bloc.dart';
import 'package:pokedex/features/detail/view/pokemon_detail_page.dart';
import 'package:pokedex/utils/app_layout.dart';

import '../bloc/pokemon_list_bloc.dart';
import '../data/pokemon_repository.dart';

class PokemonListPage extends StatelessWidget {
  const PokemonListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final pagePadding = AppLayout.pagePadding(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleSpacing: pagePadding.left,
        toolbarHeight: 80,
        title: const Text('Pokémon', style: AppTextStyles.pageTitle),
      ),
      body: SafeArea(
        top: false,
        child: BlocBuilder<PokemonListBloc, PokemonListState>(
          builder: (context, state) => switch (state) {
            PokemonListInitial() || PokemonListLoadInProgress() => const Center(
              child: CircularProgressIndicator(color: AppColors.text),
            ),
            PokemonListLoadFailure() => Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Gagal memuat daftar Pokémon.',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.mutedBody,
                    ),
                    TextButton(
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.text,
                        minimumSize: const Size(0, 48),
                      ),
                      onPressed: () {
                        BlocProvider.of<PokemonListBloc>(context)
                            .add(const PokemonListStarted());
                      },
                      child: const Text('Coba lagi'),
                    ),
                  ],
                ),
              ),
            ),
            PokemonListLoadSuccess(:final page) when page.results.isEmpty =>
              const Center(
                child: Text(
                  'Daftar Pokémon kosong.',
                  style: AppTextStyles.mutedBody,
                ),
              ),
            PokemonListLoadSuccess(:final page) => ListView.separated(
              padding: pagePadding,
              itemCount: page.results.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final pokemon = page.results[index];

                return PokemonListItem(
                  name: pokemon.name,
                  onTap: () => _openDetail(context, pokemon.detailUrl),
                );
              },
            ),
          },
        ),
      ),
    );
  }

  void _openDetail(BuildContext context, String detailUrl) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => BlocProvider<PokemonDetailBloc>(
          create: (context) => PokemonDetailBloc(
            RepositoryProvider.of<PokemonRepository>(context),
            detailUrl,
          )..add(const PokemonDetailStarted()),
          child: const PokemonDetailPage(),
        ),
      ),
    );
  }
}
