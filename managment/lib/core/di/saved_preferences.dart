import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'saved_preferences.g.dart';

/// Display choices kept between launches: the language and the theme.
///
/// Read before the first frame, so the app never opens in one language and
/// then switches. A missing or unreadable value falls back to the device.
class SavedPreferences {
  const SavedPreferences([this._prefs]);

  static const _localeKey = 'sip_mgmt_locale';
  static const _themeKey = 'sip_mgmt_theme';
  static const _languages = {'en', 'fr', 'ar'};

  final SharedPreferences? _prefs;

  static Future<SavedPreferences> load() async {
    try {
      return SavedPreferences(await SharedPreferences.getInstance());
    } catch (_) {
      return const SavedPreferences();
    }
  }

  Locale get locale {
    final saved = _prefs?.getString(_localeKey);
    if (saved != null && _languages.contains(saved)) {
      return Locale(saved);
    }
    final device =
        WidgetsBinding.instance.platformDispatcher.locale.languageCode;
    return Locale(_languages.contains(device) ? device : 'en');
  }

  void saveLocale(Locale locale) =>
      _prefs?.setString(_localeKey, locale.languageCode).ignore();

  String? get themeName => _prefs?.getString(_themeKey);

  void saveThemeName(String name) =>
      _prefs?.setString(_themeKey, name).ignore();
}

/// Replaced with the loaded values in `loadAppOverrides`.
@Riverpod(keepAlive: true)
SavedPreferences savedPreferences(Ref ref) => const SavedPreferences();
