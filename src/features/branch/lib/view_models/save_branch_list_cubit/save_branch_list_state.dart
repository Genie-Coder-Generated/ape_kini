part of 'save_branch_list_cubit.dart';

abstract class SaveBranchListState extends Equatable {
  const SaveBranchListState();
}

class SaveBranchListInitial extends SaveBranchListState {
  @override
  List<Object> get props => [];
}

class BranchSaving extends SaveBranchListState {
  @override
  List<Object?> get props => [];
}

class BranchSaved extends SaveBranchListState {
  final String? branchId;

  const BranchSaved({this.branchId});
  @override
  List<Object?> get props => [branchId];
}

class BranchListSaving extends SaveBranchListState {
  @override
  List<Object?> get props => [];
}

class BranchListSaved extends SaveBranchListState {
  @override
  List<Object?> get props => [];
}

class BranchSavingFailed extends SaveBranchListState {
  final String message;

  const BranchSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class BranchSubmissionFailed extends SaveBranchListState {
  final String message;

  const BranchSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
