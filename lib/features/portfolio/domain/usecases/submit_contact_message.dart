import '../../../../core/utils/result.dart';
import '../entities/portfolio_bundle.dart';
import '../repositories/portfolio_repository.dart';

/// Validates and queues a contact inquiry for delivery.
class SubmitContactMessage {
  const SubmitContactMessage(this._repository);

  final PortfolioRepository _repository;

  static final RegExp _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  Future<Result<String>> call(ContactMessage message) async {
    final trimmedName = message.name.trim();
    final trimmedEmail = message.email.trim();
    final trimmedBody = message.body.trim();

    if (trimmedName.isEmpty) {
      return const ResultFailure(Failure('Please enter your name.'));
    }
    if (!_emailPattern.hasMatch(trimmedEmail)) {
      return const ResultFailure(
        Failure('Please enter a valid email address.'),
      );
    }
    if (trimmedBody.isEmpty) {
      return const ResultFailure(Failure('Please enter a message.'));
    }

    return _repository.submitContactMessage(
      ContactMessage(
        name: trimmedName,
        email: trimmedEmail,
        subject: message.subject.trim(),
        body: trimmedBody,
      ),
    );
  }
}
