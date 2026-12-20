import 'package:material_ui/material_ui.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'package:shopforge_demo/app/app.dart';
import 'package:shopforge_demo/common/core/theme/theme_controller.dart';

import 'package:shopforge_demo/app/di/service_locator.dart';

import 'package:shopforge_demo/common/resources/storage_resources/local_client.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  await ThemeController.loadThemeFromStorage();

  await LocalClient.init();

  await setupServiceLocator();

  runApp(const App());
}
