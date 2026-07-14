part of 'rider_selection_cubit.dart';

abstract class RiderSelectionState extends Equatable {
  const RiderSelectionState();
}

class RiderSelectInitial extends RiderSelectionState {
  @override
  List<Object> get props => [];
}

class RiderSelected extends RiderSelectionState {
  final RiderEntity riderEntity;

  const RiderSelected(this.riderEntity);

  @override
  List<Object> get props => [riderEntity];
}

class RiderUnSelect extends RiderSelectionState {
  @override
  List<Object> get props => [];
}
