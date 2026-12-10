import '../../../../core/utils/result.dart';
import '../entities/portfolio_bundle.dart';

/// Repository contract for portfolio content and contact message submission.
abstract interface class PortfolioRepository {
  Future<Result<PortfolioBundle>> getPortfolioData();
  Future<Result<String>> submitContactMessage(ContactMessage message);
}
