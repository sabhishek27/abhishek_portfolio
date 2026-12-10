import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_saved_theme_mode.dart';
import '../../domain/usecases/save_theme_mode.dart';
import 'theme_event.dart';
import 'theme_state.dart';

/// Manages dark/light theme mode and persists changes locally.
class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  ThemeBloc({
    required this._getSavedThemeMode,
    required this._saveThemeMode,
    ThemeMode initialMode = ThemeMode.dark,
  })  : super(ThemeState(themeMode: initialMode)) {
    on<LoadSavedTheme>(_onLoadSavedTheme);
    on<ToggleTheme>(_onToggleTheme);
  }

  final GetSavedThemeMode _getSavedThemeMode;
  final SaveThemeMode _saveThemeMode;

  Future<void> _onLoadSavedTheme(
    LoadSavedTheme event,
    Emitter<ThemeState> emit,
  ) async {
    final mode = await _getSavedThemeMode();
    emit(state.copyWith(themeMode: mode));
  }

  Future<void> _onToggleTheme(
    ToggleTheme event,
    Emitter<ThemeState> emit,
  ) async {
    final nextMode =
        state.themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    emit(state.copyWith(themeMode: nextMode));
    await _saveThemeMode(nextMode);
  }
}
