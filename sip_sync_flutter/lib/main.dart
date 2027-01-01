import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'core/di/app_bootstrap.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final overrides = await loadAppOverrides();
  runApp(ProviderScope(overrides: overrides, child: const SipSyncApp()));
}
