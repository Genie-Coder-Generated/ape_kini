part of 'save_salary_list_cubit.dart';

abstract class SaveSalaryListState extends Equatable {
  const SaveSalaryListState();
}

class SaveSalaryListInitial extends SaveSalaryListState {
  @override
  List<Object> get props => [];
}

class SalarySaving extends SaveSalaryListState {
  @override
  List<Object?> get props => [];
}

class SalarySaved extends SaveSalaryListState {
  final String? salaryId;

  const SalarySaved({this.salaryId});
  @override
  List<Object?> get props => [salaryId];
}

class SalaryListSaving extends SaveSalaryListState {
  @override
  List<Object?> get props => [];
}

class SalaryListSaved extends SaveSalaryListState {
  @override
  List<Object?> get props => [];
}

class SalarySavingFailed extends SaveSalaryListState {
  final String message;

  const SalarySavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class SalarySubmissionFailed extends SaveSalaryListState {
  final String message;

  const SalarySubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
