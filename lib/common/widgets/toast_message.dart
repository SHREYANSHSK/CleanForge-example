import 'package:material_ui/material_ui.dart';

import 'package:toastification/toastification.dart';

import 'package:shopforge_demo/routes/app_router.dart';

ToastificationItem showToastNotification({
  required String title,
  required String body,
  ToastificationType? messageType,
  BuildContext? context,
}) {
  final targetContext = context ?? AppRouter.navigatorKey.currentContext;

  final theme = targetContext != null ? Theme.of(targetContext) : null;

  return toastification.show(
    context: targetContext,
    title: Text(title, style: theme?.textTheme.titleMedium),
    description: Text(body, style: theme?.textTheme.bodyMedium),
    autoCloseDuration: const Duration(seconds: 5),
    closeButtonShowType: CloseButtonShowType.onHover,
    dragToClose: true,
    style: ToastificationStyle.fillColored,
    pauseOnHover: true,
    showProgressBar: true,
    backgroundColor: theme?.colorScheme.surface,
    type: messageType ?? ToastificationType.info,
    alignment: Alignment.topRight,
  );
}
