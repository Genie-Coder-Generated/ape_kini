part of 'due_delete_cubit.dart';

class DueDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const DueDeleteState({this.formStatus = const InitialFormState()});

  DueDeleteState copyWith({FormSubmissionState? formStatus}) =>
      DueDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
