import 'package:equatable/equatable.dart';

import '../../domain/entities/portfolio_bundle.dart';

sealed class ContactEvent extends Equatable {
  const ContactEvent();

  @override
  List<Object?> get props => [];
}

final class SubmitContactRequested extends ContactEvent {
  const SubmitContactRequested(this.message);

  final ContactMessage message;

  @override
  List<Object?> get props => [message];
}

final class CopyEmailRequested extends ContactEvent {
  const CopyEmailRequested();
}

final class ResetCopyEmailBadge extends ContactEvent {
  const ResetCopyEmailBadge();
}
