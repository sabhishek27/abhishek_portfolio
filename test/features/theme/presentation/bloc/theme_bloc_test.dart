import 'package:abhishek_portfolio/features/theme/data/datasources/theme_local_datasource.dart';
import 'package:abhishek_portfolio/features/theme/data/repositories/theme_repository_impl.dart';
import 'package:abhishek_portfolio/features/theme/domain/usecases/get_saved_theme_mode.dart';
import 'package:abhishek_portfolio/features/theme/domain/usecases/save_theme_mode.dart';
import 'package:abhishek_portfolio/features/theme/presentation/bloc/theme_bloc.dart';
import 'package:abhishek_portfolio/features/theme/presentation/bloc/theme_event.dart';
import 'package:abhishek_portfolio/features/theme/presentation/bloc/theme_state.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('ThemeBloc', () {
    late ThemeBloc Function() buildBloc;

    setUp(() async {
      SharedPreferences.setMockInitialValues({'abhishek-portfolio-theme': 'light'});
      final prefs = await SharedPreferences.getInstance();
      final repo = ThemeRepositoryImpl(ThemeLocalDataSourceImpl(prefs));
      buildBloc = () => ThemeBloc(
            getSavedThemeMode: GetSavedThemeMode(repo),
            saveThemeMode: SaveThemeMode(repo),
          );
    });

    blocTest<ThemeBloc, ThemeState>(
      'loads saved light theme and toggles back to dark',
      build: () => buildBloc(),
      act: (bloc) async {
        bloc.add(const LoadSavedTheme());
        await Future<void>.delayed(Duration.zero);
        bloc.add(const ToggleTheme());
      },
      expect: () => [
        const ThemeState(themeMode: ThemeMode.light),
        const ThemeState(themeMode: ThemeMode.dark),
      ],
    );
  });
}
