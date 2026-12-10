import '../../../../core/utils/result.dart';
import '../entities/portfolio_bundle.dart';
import '../repositories/portfolio_repository.dart';

/// Loads the complete portfolio profile, experience, projects, and skills.
class GetPortfolioData {
  const GetPortfolioData(this._repository);

  final PortfolioRepository _repository;

  Future<Result<PortfolioBundle>> call() => _repository.getPortfolioData();
}
