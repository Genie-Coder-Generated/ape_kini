part of 'save_issue_list_cubit.dart';

abstract class SaveIssueListState extends Equatable {
  const SaveIssueListState();
}

class SaveIssueListInitial extends SaveIssueListState {
  @override
  List<Object> get props => [];
}

class IssueSaving extends SaveIssueListState {
  @override
  List<Object?> get props => [];
}

class IssueSaved extends SaveIssueListState {
  final String? issueId;

  const IssueSaved({this.issueId});
  @override
  List<Object?> get props => [issueId];
}

class IssueListSaving extends SaveIssueListState {
  @override
  List<Object?> get props => [];
}

class IssueListSaved extends SaveIssueListState {
  @override
  List<Object?> get props => [];
}

class IssueSavingFailed extends SaveIssueListState {
  final String message;

  const IssueSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class IssueSubmissionFailed extends SaveIssueListState {
  final String message;

  const IssueSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
