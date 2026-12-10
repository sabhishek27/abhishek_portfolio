import 'package:flutter/material.dart';

import '../repositories/theme_repository.dart';

/// Retrieves the persisted [ThemeMode] preference.
class GetSavedThemeMode {
  const GetSavedThemeMode(this._repository);

  final ThemeRepository _repository;

  Future<ThemeMode> call() => _repository.getSavedThemeMode();
}
