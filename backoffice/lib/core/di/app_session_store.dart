import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

/// Persists the opaque bearer token and super-admin session.
class AppSessionStore extends ChangeNotifier implements ClientAuthKeyProvider {
  AppSessionStore();

  static const _tokenKey = 'sip_backoffice_token';
  static const _sessionKey = 'sip_backoffice_session';

  String? _token;
  bool _expired = false;
  SuperAdminSessionView? superAdmin;

  String? get token => _token;

  /// True after the server ended the session, until the next sign-in.
  bool get isExpired => _expired;
  bool get isSignedIn => _token != null && _token!.isNotEmpty;

  @override
  Future<String?> get authHeaderValue async {
    final t = _token;
    if (t == null || t.isEmpty) {
      return null;
    }
    return wrapAsBearerAuthHeaderValue(t);
  }

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString(_tokenKey);
    final raw = prefs.getString(_sessionKey);
    if (raw != null && raw.isNotEmpty) {
      try {
        superAdmin = SuperAdminSessionView.fromJson(
          jsonDecode(raw) as Map<String, dynamic>,
        );
      } catch (_) {
        superAdmin = null;
      }
    }
    notifyListeners();
  }

  Future<void> _persistSession() async {
    final prefs = await SharedPreferences.getInstance();
    final view = superAdmin;
    if (view == null) {
      await prefs.remove(_sessionKey);
      return;
    }
    await prefs.setString(_sessionKey, jsonEncode(view.toJson()));
  }

  Future<void> applyAuth(AuthTokenResult result) async {
    _token = result.token;
    _expired = false;
    superAdmin = result.superAdmin;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, result.token);
    await _persistSession();
    notifyListeners();
  }

  Future<void> setSuperAdmin(SuperAdminSessionView view) async {
    superAdmin = view;
    await _persistSession();
    notifyListeners();
  }

  /// Ends a session the server rejected. Sign-in then explains why.
  Future<void> expire() async {
    if (!isSignedIn) {
      return;
    }
    _expired = true;
    await _clear();
  }

  Future<void> clear() {
    _expired = false;
    return _clear();
  }

  Future<void> _clear() async {
    _token = null;
    superAdmin = null;
    // Tell the router first: a slow or failing disk must not keep the user on
    // a page they can no longer use.
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
    await prefs.remove(_sessionKey);
  }
}
