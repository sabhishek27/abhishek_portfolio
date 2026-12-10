import 'package:flutter/material.dart';

/// Abstraction for reading and persisting the user's preferred [ThemeMode].
abstract interface class ThemeRepository {
  Future<ThemeMode> getSavedThemeMode();
  Future<void> saveThemeMode(ThemeMode mode);
}
