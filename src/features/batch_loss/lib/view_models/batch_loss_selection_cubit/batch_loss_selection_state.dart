part of 'batch_loss_selection_cubit.dart';

abstract class BatchLossSelectionState extends Equatable {
  const BatchLossSelectionState();
}

class BatchLossSelectInitial extends BatchLossSelectionState {
  @override
  List<Object> get props => [];
}

class BatchLossSelected extends BatchLossSelectionState {
  final BatchLossEntity batchLossEntity;

  const BatchLossSelected(this.batchLossEntity);

  @override
  List<Object> get props => [batchLossEntity];
}

class BatchLossUnSelect extends BatchLossSelectionState {
  @override
  List<Object> get props => [];
}
