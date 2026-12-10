import 'package:abhishek_portfolio/features/portfolio/data/datasources/portfolio_local_datasource.dart';
import 'package:abhishek_portfolio/features/portfolio/data/repositories/portfolio_repository_impl.dart';
import 'package:abhishek_portfolio/features/portfolio/domain/entities/portfolio_bundle.dart';
import 'package:abhishek_portfolio/features/portfolio/domain/usecases/submit_contact_message.dart';
import 'package:abhishek_portfolio/features/portfolio/presentation/bloc/contact_bloc.dart';
import 'package:abhishek_portfolio/features/portfolio/presentation/bloc/contact_event.dart';
import 'package:abhishek_portfolio/features/portfolio/presentation/bloc/contact_state.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late SubmitContactMessage submitContactMessage;

  setUp(() {
    const dataSource = PortfolioLocalDataSourceImpl();
    const repository = PortfolioRepositoryImpl(dataSource);
    submitContactMessage = SubmitContactMessage(repository);
  });

  group('ContactBloc', () {
    blocTest<ContactBloc, ContactState>(
      'emits submitted confirmation when message is valid',
      build: () => ContactBloc(submitContactMessage: submitContactMessage),
      act: (bloc) => bloc.add(
        const SubmitContactRequested(
          ContactMessage(
            name: 'Priya Nair',
            email: 'priya@company.dev',
            subject: 'Senior Flutter Role',
            body: 'Would love to discuss a Flutter architect role.',
          ),
        ),
      ),
      expect: () => [
        const ContactState(status: ContactStatus.submitting),
        const ContactState(
          status: ContactStatus.submitted,
          statusMessage:
              'Message queued for sanga.abhishek456@gmail.com. Thanks, Priya Nair!',
        ),
      ],
    );

    blocTest<ContactBloc, ContactState>(
      'emits failure when email is invalid',
      build: () => ContactBloc(submitContactMessage: submitContactMessage),
      act: (bloc) => bloc.add(
        const SubmitContactRequested(
          ContactMessage(
            name: 'Priya',
            email: 'not-an-email',
            subject: '',
            body: 'Hello',
          ),
        ),
      ),
      expect: () => [
        const ContactState(status: ContactStatus.submitting),
        const ContactState(
          status: ContactStatus.failure,
          statusMessage: 'Please enter a valid email address.',
        ),
      ],
    );
  });
}
