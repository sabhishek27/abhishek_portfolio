import 'package:equatable/equatable.dart';

sealed class ThemeEvent extends Equatable {
  const ThemeEvent();

  @override
  List<Object?> get props => [];
}

final class LoadSavedTheme extends ThemeEvent {
  const LoadSavedTheme();
}

final class ToggleTheme extends ThemeEvent {
  const ToggleTheme();
}
