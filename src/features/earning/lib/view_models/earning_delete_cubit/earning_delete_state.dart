part of 'earning_delete_cubit.dart';

class EarningDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const EarningDeleteState({this.formStatus = const InitialFormState()});

  EarningDeleteState copyWith({FormSubmissionState? formStatus}) =>
      EarningDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
