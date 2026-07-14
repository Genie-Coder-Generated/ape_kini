part of 'cash_delete_cubit.dart';

class CashDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const CashDeleteState({this.formStatus = const InitialFormState()});

  CashDeleteState copyWith({FormSubmissionState? formStatus}) =>
      CashDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
