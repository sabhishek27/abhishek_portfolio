import 'package:flutter/material.dart';

import '../repositories/theme_repository.dart';

/// Persists the selected [ThemeMode] preference.
class SaveThemeMode {
  const SaveThemeMode(this._repository);

  final ThemeRepository _repository;

  Future<void> call(ThemeMode mode) => _repository.saveThemeMode(mode);
}
