part of 'due_list_cubit.dart';

abstract class DueListState extends Equatable {
  const DueListState();
}

class DueListInitial extends DueListState {
  @override
  List<Object> get props => [];
}

class DueListLoading extends DueListState {
  @override
  List<Object?> get props => [];
}

class DueListEmpty extends DueListState {
  @override
  List<Object> get props => [];
}

class DueListLoaded extends DueListState {
  final List<DueEntity> dueList;

  const DueListLoaded({required this.dueList});

  @override
  List<Object> get props => [dueList];
}

class DueListLoadingFailed extends DueListState {
  final String message;

  const DueListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
