import 'package:material_ui/material_ui.dart';

import 'package:toastification/toastification.dart';

import 'package:shopforge_demo/common/core/theme/theme.dart';
import 'package:shopforge_demo/common/core/theme/theme_controller.dart';

import 'package:shopforge_demo/routes/app_router.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ToastificationWrapper(
      child: ValueListenableBuilder<ThemeMode>(
        valueListenable: ThemeController.currentTheme,
        builder: (context, themeMode, _) {
          return MaterialApp.router(
            title: 'shopforge_demo',

            routerConfig: AppRouter.router,

            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeMode,
          );
        },
      ),
    );
  }
}
