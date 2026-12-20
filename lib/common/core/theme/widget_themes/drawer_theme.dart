import 'package:material_ui/material_ui.dart';
import 'package:shopforge_demo/common/resources/app_resources/app_colors.dart';

class RDrawerTheme {
  RDrawerTheme._();

  static DrawerThemeData lightDrawerTheme = const DrawerThemeData(
    elevation: 2,
    shadowColor: AppColors.primaryLight,
    backgroundColor: AppColors.white,
    surfaceTintColor: AppColors.primary,
    scrimColor: AppColors.overlayDark,
  );

  static DrawerThemeData darkDrawerTheme = DrawerThemeData(
    elevation: 2,
    backgroundColor: AppColors.surfaceElevated,
    surfaceTintColor: AppColors.primary,
    scrimColor: AppColors.black.withValues(alpha: 0.7),
  );
}
