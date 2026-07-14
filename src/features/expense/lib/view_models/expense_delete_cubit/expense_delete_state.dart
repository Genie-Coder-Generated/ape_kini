part of 'expense_delete_cubit.dart';

class ExpenseDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const ExpenseDeleteState({this.formStatus = const InitialFormState()});

  ExpenseDeleteState copyWith({FormSubmissionState? formStatus}) =>
      ExpenseDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
