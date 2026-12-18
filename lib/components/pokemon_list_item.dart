import 'package:material_ui/material_ui.dart';
import 'package:pokedex/constants/app_colors.dart';

class PokemonListItem extends StatelessWidget {
  const PokemonListItem({super.key, required this.name, required this.onTap});

  final String name;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final displayName = name
        .split('-')
        .where((part) => part.isNotEmpty)
        .map((part) => '${part[0].toUpperCase()}${part.substring(1)}')
        .join(' ');

    return Material(
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20),
        minTileHeight: 64,
        minVerticalPadding: 16,
        title: Text(
          displayName,
          style: const TextStyle(
            color: AppColors.text,
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: const Icon(
          Icons.chevron_right_rounded,
          color: AppColors.muted,
          size: 24,
        ),
        focusColor: AppColors.focus,
        hoverColor: AppColors.hover,
        splashColor: AppColors.splash,
        onTap: onTap,
      ),
    );
  }
}
