part of 'edit_issue_cubit.dart';

class EditIssueState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? issueId;

  const EditIssueState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.issueId,
  });

  EditIssueState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? issueId,
  }) {
    return EditIssueState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      issueId: issueId ?? this.issueId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        issueId,
      ];
}
