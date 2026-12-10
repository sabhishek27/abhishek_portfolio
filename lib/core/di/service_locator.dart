import 'package:shared_preferences/shared_preferences.dart';

import '../../features/portfolio/data/datasources/portfolio_local_datasource.dart';
import '../../features/portfolio/data/repositories/portfolio_repository_impl.dart';
import '../../features/portfolio/domain/repositories/portfolio_repository.dart';
import '../../features/portfolio/domain/usecases/get_portfolio_data.dart';
import '../../features/portfolio/domain/usecases/submit_contact_message.dart';
import '../../features/portfolio/presentation/bloc/contact_bloc.dart';
import '../../features/portfolio/presentation/bloc/portfolio_bloc.dart';
import '../../features/theme/data/datasources/theme_local_datasource.dart';
import '../../features/theme/data/repositories/theme_repository_impl.dart';
import '../../features/theme/domain/repositories/theme_repository.dart';
import '../../features/theme/domain/usecases/get_saved_theme_mode.dart';
import '../../features/theme/domain/usecases/save_theme_mode.dart';
import '../../features/theme/presentation/bloc/theme_bloc.dart';

/// Pure dependency container wiring data sources, repositories, use cases,
/// and BLoCs cleanly across layers.
class ServiceLocator {
  ServiceLocator._({
    required this.themeRepository,
    required this.portfolioRepository,
    required this.getSavedThemeMode,
    required this.saveThemeMode,
    required this.getPortfolioData,
    required this.submitContactMessage,
  });

  final ThemeRepository themeRepository;
  final PortfolioRepository portfolioRepository;
  final GetSavedThemeMode getSavedThemeMode;
  final SaveThemeMode saveThemeMode;
  final GetPortfolioData getPortfolioData;
  final SubmitContactMessage submitContactMessage;

  static Future<ServiceLocator> initialize() async {
    final preferences = await SharedPreferences.getInstance();
    final themeDataSource = ThemeLocalDataSourceImpl(preferences);
    final themeRepo = ThemeRepositoryImpl(themeDataSource);

    const portfolioDataSource = PortfolioLocalDataSourceImpl();
    const portfolioRepo = PortfolioRepositoryImpl(portfolioDataSource);

    return ServiceLocator._(
      themeRepository: themeRepo,
      portfolioRepository: portfolioRepo,
      getSavedThemeMode: GetSavedThemeMode(themeRepo),
      saveThemeMode: SaveThemeMode(themeRepo),
      getPortfolioData: GetPortfolioData(portfolioRepo),
      submitContactMessage: SubmitContactMessage(portfolioRepo),
    );
  }

  ThemeBloc createThemeBloc() => ThemeBloc(
        getSavedThemeMode: getSavedThemeMode,
        saveThemeMode: saveThemeMode,
      );

  PortfolioBloc createPortfolioBloc() => PortfolioBloc(
        getPortfolioData: getPortfolioData,
      );

  ContactBloc createContactBloc() => ContactBloc(
        submitContactMessage: submitContactMessage,
      );
}
