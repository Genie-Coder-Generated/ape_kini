part of 'branch_list_cubit.dart';

abstract class BranchListState extends Equatable {
  const BranchListState();
}

class BranchListInitial extends BranchListState {
  @override
  List<Object> get props => [];
}

class BranchListLoading extends BranchListState {
  @override
  List<Object?> get props => [];
}

class BranchListEmpty extends BranchListState {
  @override
  List<Object> get props => [];
}

class BranchListLoaded extends BranchListState {
  final List<BranchEntity> branchList;

  const BranchListLoaded({required this.branchList});

  @override
  List<Object> get props => [branchList];
}

class BranchListLoadingFailed extends BranchListState {
  final String message;

  const BranchListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
