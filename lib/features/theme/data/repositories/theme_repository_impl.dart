import 'package:flutter/material.dart';

import '../../domain/repositories/theme_repository.dart';
import '../datasources/theme_local_datasource.dart';

/// Repository implementation mapping stored theme strings to [ThemeMode].
class ThemeRepositoryImpl implements ThemeRepository {
  const ThemeRepositoryImpl(this._localDataSource);

  final ThemeLocalDataSource _localDataSource;

  @override
  Future<ThemeMode> getSavedThemeMode() async {
    final saved = await _localDataSource.readThemeKey();
    if (saved == 'light') {
      return ThemeMode.light;
    }
    return ThemeMode.dark;
  }

  @override
  Future<void> saveThemeMode(ThemeMode mode) async {
    final value = mode == ThemeMode.light ? 'light' : 'dark';
    await _localDataSource.writeThemeKey(value);
  }
}
