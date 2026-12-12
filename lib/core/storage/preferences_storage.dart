import 'package:shared_preferences/shared_preferences.dart';

/// Small settings kept on the phone: appearance, language and notification
/// choices. Nothing secret goes here (tokens use the secure storage).
class PreferencesStorage {
  const PreferencesStorage(this._prefs);

  final SharedPreferences _prefs;

  static const _theme = 'theme_mode';
  static const _locale = 'locale_code';
  static const _notifyPrefix = 'notify_';

  String? get themeMode => _prefs.getString(_theme);

  Future<void> setThemeMode(String value) => _prefs.setString(_theme, value);

  /// null means "follow the phone's language".
  String? get localeCode => _prefs.getString(_locale);

  Future<void> setLocaleCode(String? code) {
    return code == null
        ? _prefs.remove(_locale)
        : _prefs.setString(_locale, code);
  }

  bool notify(String key, {required bool fallback}) {
    return _prefs.getBool('$_notifyPrefix$key') ?? fallback;
  }

  Future<void> setNotify(String key, {required bool value}) {
    return _prefs.setBool('$_notifyPrefix$key', value);
  }

  String? readString(String key) => _prefs.getString(key);

  Future<void> writeString(String key, String value) {
    return _prefs.setString(key, value);
  }

  Future<void> remove(String key) => _prefs.remove(key);

  /// True once the developer tools were unlocked in Settings.
  bool get developerMode => _prefs.getBool('developer_mode') ?? false;

  Future<void> setDeveloperMode({required bool value}) {
    return _prefs.setBool('developer_mode', value);
  }

  /// True once the intro slides were shown (or skipped).
  bool get onboardingSeen => _prefs.getBool('onboarding_seen') ?? false;

  Future<void> setOnboardingSeen() => _prefs.setBool('onboarding_seen', true);
}
