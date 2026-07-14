part of 'issue_delete_cubit.dart';

class IssueDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const IssueDeleteState({this.formStatus = const InitialFormState()});

  IssueDeleteState copyWith({FormSubmissionState? formStatus}) =>
      IssueDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
