part of 'batch_loss_delete_cubit.dart';

class BatchLossDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const BatchLossDeleteState({this.formStatus = const InitialFormState()});

  BatchLossDeleteState copyWith({FormSubmissionState? formStatus}) =>
      BatchLossDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
