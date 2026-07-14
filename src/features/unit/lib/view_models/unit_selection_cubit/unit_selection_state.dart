part of 'unit_selection_cubit.dart';

abstract class UnitSelectionState extends Equatable {
  const UnitSelectionState();
}

class UnitSelectInitial extends UnitSelectionState {
  @override
  List<Object> get props => [];
}

class UnitSelected extends UnitSelectionState {
  final UnitEntity unitEntity;

  const UnitSelected(this.unitEntity);

  @override
  List<Object> get props => [unitEntity];
}

class UnitUnSelect extends UnitSelectionState {
  @override
  List<Object> get props => [];
}
