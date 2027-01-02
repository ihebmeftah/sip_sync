import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import 'app.dart';
import 'core/di/app_bootstrap.dart';
import 'core/errors/retry_policy.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/app_status_views.dart';
import 'l10n/generated/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (kReleaseMode) {
    // One broken widget must not cover the page in an unexplained grey box.
    // The error is still reported to the log.
    ErrorWidget.builder = (_) => const _BrokenWidget();
  }
  await startApp();
}

/// Loads the saved session and opens the app. If that fails, the user gets a
/// retry instead of a blank window.
Future<void> startApp({
  Future<List<Override>> Function() load = loadAppOverrides,
}) async {
  try {
    final overrides = await load();
    runApp(
      ProviderScope(
        key: UniqueKey(),
        retry: appRetry,
        overrides: overrides,
        child: const SipSyncApp(),
      ),
    );
  } catch (error, stackTrace) {
    FlutterError.reportError(
      FlutterErrorDetails(exception: error, stack: stackTrace),
    );
    runApp(
      _StartupFailedApp(
        key: UniqueKey(),
        error: error,
        onRetry: () => startApp(load: load),
      ),
    );
  }
}

class _StartupFailedApp extends StatefulWidget {
  const _StartupFailedApp({
    super.key,
    required this.error,
    required this.onRetry,
  });

  final Object error;
  final VoidCallback onRetry;

  @override
  State<_StartupFailedApp> createState() => _StartupFailedAppState();
}

class _StartupFailedAppState extends State<_StartupFailedApp> {
  var _retrying = false;

  @override
  Widget build(BuildContext context) {
    final home = Scaffold(
      body: SafeArea(
        child: AppLoadErrorView(
          error: widget.error,
          retrying: _retrying,
          onRetry: () {
            setState(() => _retrying = true);
            widget.onRetry();
          },
        ),
      ),
    );
    return ShadApp.custom(
      theme: AppTheme.shadLight(),
      appBuilder: (context) => MaterialApp(
        theme: AppTheme.material(Theme.of(context)),
        debugShowCheckedModeBanner: false,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalShadLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        home: home,
      ),
    );
  }
}

/// Stands in for a widget that threw while building in a release build.
class _BrokenWidget extends StatelessWidget {
  const _BrokenWidget();

  @override
  Widget build(BuildContext context) {
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    return Directionality(
      textDirection: Directionality.maybeOf(context) ?? TextDirection.ltr,
      child: Center(
        child: Text(
          l10n?.errorGeneric ?? '',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
    );
  }
}
