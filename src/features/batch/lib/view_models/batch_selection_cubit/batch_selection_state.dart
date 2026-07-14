part of 'batch_selection_cubit.dart';

abstract class BatchSelectionState extends Equatable {
  const BatchSelectionState();
}

class BatchSelectInitial extends BatchSelectionState {
  @override
  List<Object> get props => [];
}

class BatchSelected extends BatchSelectionState {
  final BatchEntity batchEntity;

  const BatchSelected(this.batchEntity);

  @override
  List<Object> get props => [batchEntity];
}

class BatchUnSelect extends BatchSelectionState {
  @override
  List<Object> get props => [];
}
