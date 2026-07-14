part of 'branch_selection_cubit.dart';

abstract class BranchSelectionState extends Equatable {
  const BranchSelectionState();
}

class BranchSelectInitial extends BranchSelectionState {
  @override
  List<Object> get props => [];
}

class BranchSelected extends BranchSelectionState {
  final BranchEntity branchEntity;

  const BranchSelected(this.branchEntity);

  @override
  List<Object> get props => [branchEntity];
}

class BranchUnSelect extends BranchSelectionState {
  @override
  List<Object> get props => [];
}
