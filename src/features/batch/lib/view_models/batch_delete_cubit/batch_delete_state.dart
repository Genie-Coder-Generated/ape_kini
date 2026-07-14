part of 'batch_delete_cubit.dart';

class BatchDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const BatchDeleteState({this.formStatus = const InitialFormState()});

  BatchDeleteState copyWith({FormSubmissionState? formStatus}) =>
      BatchDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
