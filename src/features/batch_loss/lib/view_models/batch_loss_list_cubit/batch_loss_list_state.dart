part of 'batch_loss_list_cubit.dart';

abstract class BatchLossListState extends Equatable {
  const BatchLossListState();
}

class BatchLossListInitial extends BatchLossListState {
  @override
  List<Object> get props => [];
}

class BatchLossListLoading extends BatchLossListState {
  @override
  List<Object?> get props => [];
}

class BatchLossListEmpty extends BatchLossListState {
  @override
  List<Object> get props => [];
}

class BatchLossListLoaded extends BatchLossListState {
  final List<BatchLossEntity> batchLossList;

  const BatchLossListLoaded({required this.batchLossList});

  @override
  List<Object> get props => [batchLossList];
}

class BatchLossListLoadingFailed extends BatchLossListState {
  final String message;

  const BatchLossListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
