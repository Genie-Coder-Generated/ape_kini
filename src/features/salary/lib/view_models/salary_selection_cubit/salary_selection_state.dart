part of 'salary_selection_cubit.dart';

abstract class SalarySelectionState extends Equatable {
  const SalarySelectionState();
}

class SalarySelectInitial extends SalarySelectionState {
  @override
  List<Object> get props => [];
}

class SalarySelected extends SalarySelectionState {
  final SalaryEntity salaryEntity;

  const SalarySelected(this.salaryEntity);

  @override
  List<Object> get props => [salaryEntity];
}

class SalaryUnSelect extends SalarySelectionState {
  @override
  List<Object> get props => [];
}
