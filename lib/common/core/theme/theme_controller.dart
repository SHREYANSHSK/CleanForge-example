import 'package:material_ui/material_ui.dart';

import 'package:shopforge_demo/common/resources/storage_resources/local_client.dart';
import 'package:shopforge_demo/common/resources/storage_resources/local_keys.dart';

class ThemeController {
  ThemeController._();

  static final ValueNotifier<ThemeMode> currentTheme = ValueNotifier<ThemeMode>(
    ThemeMode.system,
  );

  static Future<void> loadThemeFromStorage() async {
    try {
      final savedTheme = await LocalClient.getValue<String>(
        key: LocalKeys.themePreferenceKey,
      );
      if (savedTheme != null) {
        currentTheme.value = switch (savedTheme) {
          'light' => ThemeMode.light,
          'dark' => ThemeMode.dark,
          _ => ThemeMode.system,
        };
      }
    } catch (_) {
      currentTheme.value = ThemeMode.system;
    }
  }

  static Future<void> _saveThemeToStorage(ThemeMode theme) async {
    final themeString = switch (theme) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
    await LocalClient.saveValue(
      key: LocalKeys.themePreferenceKey,
      value: themeString,
    );
  }

  static Future<void> toggleTheme() async {
    final newTheme = currentTheme.value == ThemeMode.light
        ? ThemeMode.dark
        : ThemeMode.light;
    currentTheme.value = newTheme;

    await _saveThemeToStorage(newTheme);
  }

  static Future<void> setThemeMode(ThemeMode mode) async {
    currentTheme.value = mode;

    await _saveThemeToStorage(mode);
  }

  static bool get isDarkMode => currentTheme.value == ThemeMode.dark;
  static bool get isLightMode => currentTheme.value == ThemeMode.light;
  static bool get isSystemMode => currentTheme.value == ThemeMode.system;
}
