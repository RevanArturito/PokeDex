import 'package:material_ui/material_ui.dart';
import 'package:pokedex/constants/app_colors.dart';

class PokemonStatItem extends StatelessWidget {
  const PokemonStatItem({super.key, required this.label, required this.value});

  static const maxValue = 255;

  final String label;
  final int value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Expanded(
              child: Text(
                label,
                style: const TextStyle(color: AppColors.muted, fontSize: 15),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              value.toString(),
              style: const TextStyle(
                color: AppColors.text,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ExcludeSemantics(
          child: LinearProgressIndicator(
            value: (value / maxValue).clamp(0.0, 1.0),
            minHeight: 6,
            color: AppColors.text,
            backgroundColor: AppColors.border,
            borderRadius: BorderRadius.circular(4),
            trackGap: 0,
            stopIndicatorRadius: 0,
          ),
        ),
      ],
    );
  }
}
