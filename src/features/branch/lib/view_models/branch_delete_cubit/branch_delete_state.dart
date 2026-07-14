part of 'branch_delete_cubit.dart';

class BranchDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const BranchDeleteState({this.formStatus = const InitialFormState()});

  BranchDeleteState copyWith({FormSubmissionState? formStatus}) =>
      BranchDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
