import 'package:flutter/painting.dart';

import 'app_colors.dart';

abstract final class AppTextStyles {
  static const pageTitle = TextStyle(
    color: AppColors.text,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    letterSpacing: -1,
  );

  static const sectionTitle = TextStyle(
    color: AppColors.text,
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );

  static const mutedBody = TextStyle(color: AppColors.muted);
}
