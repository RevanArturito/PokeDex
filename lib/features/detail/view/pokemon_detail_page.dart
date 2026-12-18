import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pokedex/components/app_rounded_card.dart';
import 'package:pokedex/components/detail_value_card.dart';
import 'package:pokedex/components/pokemon_stat_item.dart';
import 'package:pokedex/constants/app_colors.dart';
import 'package:pokedex/constants/app_text_styles.dart';
import 'package:pokedex/utils/app_layout.dart';
import 'package:pokedex/utils/pokemon_formatter.dart';

import '../bloc/pokemon_detail_bloc.dart';
import '../data/pokemon_detail_model.dart';

class PokemonDetailPage extends StatelessWidget {
  const PokemonDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.text,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleSpacing: 0,
        title: const Text('Detail Pokémon', style: AppTextStyles.sectionTitle),
      ),
      body: SafeArea(
        top: false,
        child: BlocBuilder<PokemonDetailBloc, PokemonDetailState>(
          builder: (context, state) => switch (state) {
            PokemonDetailInitial() ||
            PokemonDetailLoadInProgress() => const Center(
              child: CircularProgressIndicator(color: AppColors.text),
            ),
            PokemonDetailLoadFailure() => Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Gagal memuat detail Pokémon.',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.mutedBody,
                    ),
                    TextButton(
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.text,
                        minimumSize: const Size(0, 48),
                      ),
                      onPressed: () {
                        BlocProvider.of<PokemonDetailBloc>(context)
                            .add(const PokemonDetailStarted());
                      },
                      child: const Text('Coba lagi'),
                    ),
                  ],
                ),
              ),
            ),
            PokemonDetailLoadSuccess(:final pokemon) => _PokemonDetailContent(
              pokemon: pokemon,
            ),
          },
        ),
      ),
    );
  }
}

class _PokemonDetailContent extends StatelessWidget {
  const _PokemonDetailContent({required this.pokemon});

  final PokemonDetailModel pokemon;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: AppLayout.pagePadding(context),
      children: [
        AppRoundedCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                PokemonFormatter.number(pokemon.id),
                style: const TextStyle(
                  color: AppColors.muted,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                PokemonFormatter.displayName(pokemon.name),
                style: AppTextStyles.pageTitle,
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  if (pokemon.types.isEmpty)
                    const Text(
                      'Tipe tidak tersedia',
                      style: AppTextStyles.mutedBody,
                    ),
                  for (final type in pokemon.types)
                    Chip(
                      label: Text(PokemonFormatter.displayName(type)),
                      labelStyle: const TextStyle(
                        color: AppColors.text,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                      backgroundColor: AppColors.background,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      side: BorderSide.none,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: DetailValueCard(
                  label: 'Tinggi',
                  value: PokemonFormatter.measurement(pokemon.height, 'm'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DetailValueCard(
                  label: 'Berat',
                  value: PokemonFormatter.measurement(pokemon.weight, 'kg'),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const Text('Kemampuan', style: AppTextStyles.sectionTitle),
        const SizedBox(height: 12),
        AppRoundedCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (pokemon.abilities.isEmpty) const Text('Tidak tersedia'),
              for (final (index, ability) in pokemon.abilities.indexed) ...[
                if (index != 0)
                  const Divider(height: 24, color: AppColors.border),
                Text(
                  PokemonFormatter.displayName(ability.name),
                  style: const TextStyle(
                    color: AppColors.text,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (ability.isHidden) ...[
                  const SizedBox(height: 4),
                  const Text(
                    'Kemampuan tersembunyi',
                    style: TextStyle(color: AppColors.muted, fontSize: 13),
                  ),
                ],
              ],
            ],
          ),
        ),
        const SizedBox(height: 24),
        const Row(
          children: [
            Expanded(
              child: Text('Stat dasar', style: AppTextStyles.sectionTitle),
            ),
            SizedBox(width: 12),
            Text(
              '0–${PokemonStatItem.maxValue}',
              style: TextStyle(color: AppColors.muted, fontSize: 13),
            ),
          ],
        ),
        const SizedBox(height: 12),
        AppRoundedCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (pokemon.stats.isEmpty) const Text('Tidak tersedia'),
              for (final (index, stat) in pokemon.stats.indexed) ...[
                if (index != 0) const SizedBox(height: 16),
                PokemonStatItem(
                  label: PokemonFormatter.displayName(stat.name),
                  value: stat.baseStat,
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
