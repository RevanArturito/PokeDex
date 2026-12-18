import 'package:material_ui/material_ui.dart';
import 'package:pokedex/constants/app_colors.dart';

class AppRoundedCard extends StatelessWidget {
  const AppRoundedCard({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Padding(padding: const EdgeInsets.all(20), child: child),
    );
  }
}
