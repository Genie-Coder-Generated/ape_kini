part of 'salary_list_cubit.dart';

abstract class SalaryListState extends Equatable {
  const SalaryListState();
}

class SalaryListInitial extends SalaryListState {
  @override
  List<Object> get props => [];
}

class SalaryListLoading extends SalaryListState {
  @override
  List<Object?> get props => [];
}

class SalaryListEmpty extends SalaryListState {
  @override
  List<Object> get props => [];
}

class SalaryListLoaded extends SalaryListState {
  final List<SalaryEntity> salaryList;

  const SalaryListLoaded({required this.salaryList});

  @override
  List<Object> get props => [salaryList];
}

class SalaryListLoadingFailed extends SalaryListState {
  final String message;

  const SalaryListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
