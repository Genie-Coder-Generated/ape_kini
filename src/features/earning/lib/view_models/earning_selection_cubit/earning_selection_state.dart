part of 'earning_selection_cubit.dart';

abstract class EarningSelectionState extends Equatable {
  const EarningSelectionState();
}

class EarningSelectInitial extends EarningSelectionState {
  @override
  List<Object> get props => [];
}

class EarningSelected extends EarningSelectionState {
  final EarningEntity earningEntity;

  const EarningSelected(this.earningEntity);

  @override
  List<Object> get props => [earningEntity];
}

class EarningUnSelect extends EarningSelectionState {
  @override
  List<Object> get props => [];
}
