import 'package:material_ui/material_ui.dart';

import 'package:shopforge_demo/common/core/theme/theme_controller.dart';
import 'package:shopforge_demo/common/resources/multimedia_resources/app_icons.dart';

class ThemeSwitchIcon extends StatelessWidget {
  const ThemeSwitchIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.currentTheme,
      builder: (context, mode, _) {
        final isDark = mode == ThemeMode.dark;
        return IconButton(
          icon: Icon(
            isDark ? AppIcons.lightMode : AppIcons.darkMode,
            color: Theme.of(context).iconTheme.color,
          ),
          onPressed: ThemeController.toggleTheme,
          tooltip: isDark ? 'Switch to Light Mode' : 'Switch to Dark Mode',
        );
      },
    );
  }
}
