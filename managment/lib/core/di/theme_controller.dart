import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'saved_preferences.dart';

part 'theme_controller.g.dart';

/// Light/dark for the operations shell. Default follows the platform.
@Riverpod(keepAlive: true)
class ThemeController extends _$ThemeController {
  @override
  ThemeMode build() {
    final saved = ref.watch(savedPreferencesProvider).themeName;
    return ThemeMode.values.asNameMap()[saved] ?? ThemeMode.system;
  }

  void setMode(ThemeMode mode) {
    state = mode;
    ref.read(savedPreferencesProvider).saveThemeName(mode.name);
  }

  void toggle() {
    setMode(state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark);
  }
}
