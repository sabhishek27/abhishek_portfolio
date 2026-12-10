import 'package:equatable/equatable.dart';

enum ContactStatus { idle, submitting, submitted, failure }

class ContactState extends Equatable {
  const ContactState({
    this.status = ContactStatus.idle,
    this.statusMessage,
    this.copiedEmail = false,
  });

  final ContactStatus status;
  final String? statusMessage;
  final bool copiedEmail;

  ContactState copyWith({
    ContactStatus? status,
    String? statusMessage,
    bool? copiedEmail,
  }) {
    return ContactState(
      status: status ?? this.status,
      statusMessage: statusMessage ?? this.statusMessage,
      copiedEmail: copiedEmail ?? this.copiedEmail,
    );
  }

  @override
  List<Object?> get props => [status, statusMessage, copiedEmail];
}
