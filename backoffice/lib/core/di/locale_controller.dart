import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'saved_preferences.dart';

part 'locale_controller.g.dart';

@riverpod
class LocaleController extends _$LocaleController {
  @override
  Locale build() => ref.watch(savedPreferencesProvider).locale;

  void setLocale(Locale locale) {
    state = locale;
    ref.read(savedPreferencesProvider).saveLocale(locale);
  }
}
