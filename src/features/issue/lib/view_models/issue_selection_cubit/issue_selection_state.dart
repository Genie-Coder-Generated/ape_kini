part of 'issue_selection_cubit.dart';

abstract class IssueSelectionState extends Equatable {
  const IssueSelectionState();
}

class IssueSelectInitial extends IssueSelectionState {
  @override
  List<Object> get props => [];
}

class IssueSelected extends IssueSelectionState {
  final IssueEntity issueEntity;

  const IssueSelected(this.issueEntity);

  @override
  List<Object> get props => [issueEntity];
}

class IssueUnSelect extends IssueSelectionState {
  @override
  List<Object> get props => [];
}
