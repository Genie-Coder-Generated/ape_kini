part of 'edit_support_ticket_cubit.dart';

class EditSupportTicketState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? supportTicketId;

  const EditSupportTicketState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.supportTicketId,
  });

  EditSupportTicketState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? supportTicketId,
  }) {
    return EditSupportTicketState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      supportTicketId: supportTicketId ?? this.supportTicketId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        supportTicketId,
      ];
}
