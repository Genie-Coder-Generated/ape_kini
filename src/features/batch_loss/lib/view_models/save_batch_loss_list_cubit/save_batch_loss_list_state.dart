part of 'save_batch_loss_list_cubit.dart';

abstract class SaveBatchLossListState extends Equatable {
  const SaveBatchLossListState();
}

class SaveBatchLossListInitial extends SaveBatchLossListState {
  @override
  List<Object> get props => [];
}

class BatchLossSaving extends SaveBatchLossListState {
  @override
  List<Object?> get props => [];
}

class BatchLossSaved extends SaveBatchLossListState {
  final String? batchLossId;

  const BatchLossSaved({this.batchLossId});
  @override
  List<Object?> get props => [batchLossId];
}

class BatchLossListSaving extends SaveBatchLossListState {
  @override
  List<Object?> get props => [];
}

class BatchLossListSaved extends SaveBatchLossListState {
  @override
  List<Object?> get props => [];
}

class BatchLossSavingFailed extends SaveBatchLossListState {
  final String message;

  const BatchLossSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class BatchLossSubmissionFailed extends SaveBatchLossListState {
  final String message;

  const BatchLossSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
