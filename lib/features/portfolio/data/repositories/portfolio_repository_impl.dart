import '../../../../core/utils/result.dart';
import '../../domain/entities/portfolio_bundle.dart';
import '../../domain/repositories/portfolio_repository.dart';
import '../datasources/portfolio_local_datasource.dart';

class PortfolioRepositoryImpl implements PortfolioRepository {
  const PortfolioRepositoryImpl(this._localDataSource);

  final PortfolioLocalDataSource _localDataSource;

  @override
  Future<Result<PortfolioBundle>> getPortfolioData() async {
    try {
      final bundle = await _localDataSource.fetchPortfolioBundle();
      return Success(bundle);
    } catch (error) {
      return ResultFailure(Failure('Unable to load portfolio data: $error'));
    }
  }

  @override
  Future<Result<String>> submitContactMessage(ContactMessage message) async {
    try {
      final confirmation = await _localDataSource.queueContactMessage(message);
      return Success(confirmation);
    } catch (error) {
      return ResultFailure(Failure('Unable to send message: $error'));
    }
  }
}
