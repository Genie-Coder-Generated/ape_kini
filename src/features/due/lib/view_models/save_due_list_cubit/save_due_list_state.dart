part of 'save_due_list_cubit.dart';

abstract class SaveDueListState extends Equatable {
  const SaveDueListState();
}

class SaveDueListInitial extends SaveDueListState {
  @override
  List<Object> get props => [];
}

class DueSaving extends SaveDueListState {
  @override
  List<Object?> get props => [];
}

class DueSaved extends SaveDueListState {
  final String? dueId;

  const DueSaved({this.dueId});
  @override
  List<Object?> get props => [dueId];
}

class DueListSaving extends SaveDueListState {
  @override
  List<Object?> get props => [];
}

class DueListSaved extends SaveDueListState {
  @override
  List<Object?> get props => [];
}

class DueSavingFailed extends SaveDueListState {
  final String message;

  const DueSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class DueSubmissionFailed extends SaveDueListState {
  final String message;

  const DueSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
