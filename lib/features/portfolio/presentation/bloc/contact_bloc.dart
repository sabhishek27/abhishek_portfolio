import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/result.dart';
import '../../domain/usecases/submit_contact_message.dart';
import 'contact_event.dart';
import 'contact_state.dart';

/// Handles contact form validation, submission, and copy-email state.
class ContactBloc extends Bloc<ContactEvent, ContactState> {
  ContactBloc({required this._submitContactMessage})
      : super(const ContactState()) {
    on<SubmitContactRequested>(_onSubmitContactRequested);
    on<CopyEmailRequested>(_onCopyEmailRequested);
    on<ResetCopyEmailBadge>(_onResetCopyEmailBadge);
  }

  final SubmitContactMessage _submitContactMessage;

  Future<void> _onSubmitContactRequested(
    SubmitContactRequested event,
    Emitter<ContactState> emit,
  ) async {
    emit(state.copyWith(status: ContactStatus.submitting));
    final result = await _submitContactMessage(event.message);
    switch (result) {
      case Success(:final data):
        emit(
          state.copyWith(
            status: ContactStatus.submitted,
            statusMessage: data,
          ),
        );
      case ResultFailure(:final failure):
        emit(
          state.copyWith(
            status: ContactStatus.failure,
            statusMessage: failure.message,
          ),
        );
    }
  }

  void _onCopyEmailRequested(
    CopyEmailRequested event,
    Emitter<ContactState> emit,
  ) {
    emit(state.copyWith(copiedEmail: true));
  }

  void _onResetCopyEmailBadge(
    ResetCopyEmailBadge event,
    Emitter<ContactState> emit,
  ) {
    emit(state.copyWith(copiedEmail: false));
  }
}
