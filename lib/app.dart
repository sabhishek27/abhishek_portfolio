import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'core/di/service_locator.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_spacing.dart';
import 'core/theme/app_theme.dart';
import 'features/portfolio/presentation/bloc/portfolio_event.dart';
import 'features/theme/presentation/bloc/theme_bloc.dart';
import 'features/theme/presentation/bloc/theme_event.dart';
import 'features/theme/presentation/bloc/theme_state.dart';

/// Root widget providing BLoCs, Cobalt Blueprint themes, and GoRouter.
class AbhishekPortfolioApp extends StatefulWidget {
  const AbhishekPortfolioApp({
    required this.locator,
    this.router,
    super.key,
  });

  final ServiceLocator locator;
  final GoRouter? router;

  @override
  State<AbhishekPortfolioApp> createState() => _AbhishekPortfolioAppState();
}

class _AbhishekPortfolioAppState extends State<AbhishekPortfolioApp> {
  late final GoRouter _router = widget.router ?? createAppRouter();

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ThemeBloc>(
          create: (_) =>
              widget.locator.createThemeBloc()..add(const LoadSavedTheme()),
        ),
        BlocProvider(
          create: (_) =>
              widget.locator.createPortfolioBloc()..add(const LoadPortfolio()),
        ),
        BlocProvider(
          create: (_) => widget.locator.createContactBloc(),
        ),
      ],
      child: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, themeState) {
          return MaterialApp.router(
            title: 'Abhishek Sanga — Flutter Portfolio',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeState.themeMode,
            themeAnimationDuration: AppSpacing.themeSwitchDuration,
            themeAnimationCurve: Curves.easeInOut,
            routerConfig: _router,
          );
        },
      ),
    );
  }
}
