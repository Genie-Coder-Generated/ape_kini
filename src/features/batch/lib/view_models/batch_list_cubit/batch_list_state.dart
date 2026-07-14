part of 'batch_list_cubit.dart';

abstract class BatchListState extends Equatable {
  const BatchListState();
}

class BatchListInitial extends BatchListState {
  @override
  List<Object> get props => [];
}

class BatchListLoading extends BatchListState {
  @override
  List<Object?> get props => [];
}

class BatchListEmpty extends BatchListState {
  @override
  List<Object> get props => [];
}

class BatchListLoaded extends BatchListState {
  final List<BatchEntity> batchList;

  const BatchListLoaded({required this.batchList});

  @override
  List<Object> get props => [batchList];
}

class BatchListLoadingFailed extends BatchListState {
  final String message;

  const BatchListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
