part of 'shift_selection_cubit.dart';

abstract class ShiftSelectionState extends Equatable {
  const ShiftSelectionState();
}

class ShiftSelectInitial extends ShiftSelectionState {
  @override
  List<Object> get props => [];
}

class ShiftSelected extends ShiftSelectionState {
  final ShiftEntity shiftEntity;

  const ShiftSelected(this.shiftEntity);

  @override
  List<Object> get props => [shiftEntity];
}

class ShiftUnSelect extends ShiftSelectionState {
  @override
  List<Object> get props => [];
}
