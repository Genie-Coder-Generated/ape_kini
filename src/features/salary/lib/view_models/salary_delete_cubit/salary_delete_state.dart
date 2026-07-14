part of 'salary_delete_cubit.dart';

class SalaryDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const SalaryDeleteState({this.formStatus = const InitialFormState()});

  SalaryDeleteState copyWith({FormSubmissionState? formStatus}) =>
      SalaryDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
