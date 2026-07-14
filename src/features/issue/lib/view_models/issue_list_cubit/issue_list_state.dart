part of 'issue_list_cubit.dart';

abstract class IssueListState extends Equatable {
  const IssueListState();
}

class IssueListInitial extends IssueListState {
  @override
  List<Object> get props => [];
}

class IssueListLoading extends IssueListState {
  @override
  List<Object?> get props => [];
}

class IssueListEmpty extends IssueListState {
  @override
  List<Object> get props => [];
}

class IssueListLoaded extends IssueListState {
  final List<IssueEntity> issueList;

  const IssueListLoaded({required this.issueList});

  @override
  List<Object> get props => [issueList];
}

class IssueListLoadingFailed extends IssueListState {
  final String message;

  const IssueListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
