part of 'revenue_selection_cubit.dart';

abstract class RevenueSelectionState extends Equatable {
  const RevenueSelectionState();
}

class RevenueSelectInitial extends RevenueSelectionState {
  @override
  List<Object> get props => [];
}

class RevenueSelected extends RevenueSelectionState {
  final RevenueEntity revenueEntity;

  const RevenueSelected(this.revenueEntity);

  @override
  List<Object> get props => [revenueEntity];
}

class RevenueUnSelect extends RevenueSelectionState {
  @override
  List<Object> get props => [];
}
