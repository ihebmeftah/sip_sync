import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/di/locale_controller.dart';
import 'core/di/theme_controller.dart';
import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/view_models/auth_view_model.dart';
import 'features/notifications/widgets/notification_toast_host.dart';
import 'l10n/generated/app_localizations.dart';

class SipSyncApp extends ConsumerWidget {
  const SipSyncApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Keep auth alive so session restore runs after cold start / refresh.
    ref.watch(authViewModelProvider);
    final router = ref.watch(appRouterProvider);
    final locale = ref.watch(localeControllerProvider);
    final arabic = locale.languageCode == 'ar';
    return MaterialApp.router(
      title: 'S&S managment',
      theme: AppTheme.light(arabic: arabic),
      darkTheme: AppTheme.dark(arabic: arabic),
      themeMode: ref.watch(themeControllerProvider),
      routerConfig: router,
      debugShowCheckedModeBanner: false,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      builder: (context, child) =>
          NotificationToastHost(child: child ?? const SizedBox.shrink()),
    );
  }
}
