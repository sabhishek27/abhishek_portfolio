import 'package:shared_preferences/shared_preferences.dart';

/// Local storage data source for theme preference persistence.
abstract interface class ThemeLocalDataSource {
  Future<String?> readThemeKey();
  Future<void> writeThemeKey(String value);
}

class ThemeLocalDataSourceImpl implements ThemeLocalDataSource {
  const ThemeLocalDataSourceImpl(this._preferences);

  static const String _storageKey = 'abhishek-portfolio-theme';

  final SharedPreferences _preferences;

  @override
  Future<String?> readThemeKey() async {
    return _preferences.getString(_storageKey);
  }

  @override
  Future<void> writeThemeKey(String value) async {
    await _preferences.setString(_storageKey, value);
  }
}
