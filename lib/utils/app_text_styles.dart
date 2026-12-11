import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

class AppTextStyles {
  const AppTextStyles._();

  static const sectionTitle = TextStyle(
    color: AppColors.textPrimary,
    fontSize: 20,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.3,
  );

  static const body = TextStyle(
    color: AppColors.textSecondary,
    fontSize: 14,
    height: 1.4,
  );
}
