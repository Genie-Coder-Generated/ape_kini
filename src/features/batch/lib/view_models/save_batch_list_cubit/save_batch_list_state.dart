part of 'save_batch_list_cubit.dart';

abstract class SaveBatchListState extends Equatable {
  const SaveBatchListState();
}

class SaveBatchListInitial extends SaveBatchListState {
  @override
  List<Object> get props => [];
}

class BatchSaving extends SaveBatchListState {
  @override
  List<Object?> get props => [];
}

class BatchSaved extends SaveBatchListState {
  final String? batchId;

  const BatchSaved({this.batchId});
  @override
  List<Object?> get props => [batchId];
}

class BatchListSaving extends SaveBatchListState {
  @override
  List<Object?> get props => [];
}

class BatchListSaved extends SaveBatchListState {
  @override
  List<Object?> get props => [];
}

class BatchSavingFailed extends SaveBatchListState {
  final String message;

  const BatchSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class BatchSubmissionFailed extends SaveBatchListState {
  final String message;

  const BatchSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
