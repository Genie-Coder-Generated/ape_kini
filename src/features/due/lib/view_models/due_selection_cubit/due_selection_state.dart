part of 'due_selection_cubit.dart';

abstract class DueSelectionState extends Equatable {
  const DueSelectionState();
}

class DueSelectInitial extends DueSelectionState {
  @override
  List<Object> get props => [];
}

class DueSelected extends DueSelectionState {
  final DueEntity dueEntity;

  const DueSelected(this.dueEntity);

  @override
  List<Object> get props => [dueEntity];
}

class DueUnSelect extends DueSelectionState {
  @override
  List<Object> get props => [];
}
