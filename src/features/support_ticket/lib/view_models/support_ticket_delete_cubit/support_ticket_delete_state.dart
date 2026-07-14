part of 'support_ticket_delete_cubit.dart';

class SupportTicketDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const SupportTicketDeleteState({this.formStatus = const InitialFormState()});

  SupportTicketDeleteState copyWith({FormSubmissionState? formStatus}) =>
      SupportTicketDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
