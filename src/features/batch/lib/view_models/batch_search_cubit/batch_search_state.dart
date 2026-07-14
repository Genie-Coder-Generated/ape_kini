part of 'batch_search_cubit.dart';

abstract class BatchSearchState extends Equatable {
  const BatchSearchState();
}

class BatchSearchInitial extends BatchSearchState {
  @override
  List<Object> get props => [];
}

class BatchSearchListLoaded extends BatchSearchState {
  final List<BatchEntity> batchSearchList;

  const BatchSearchListLoaded({required this.batchSearchList});

  @override
  List<Object> get props => [batchSearchList];
}
