part of 'batch_loss_search_cubit.dart';

abstract class BatchLossSearchState extends Equatable {
  const BatchLossSearchState();
}

class BatchLossSearchInitial extends BatchLossSearchState {
  @override
  List<Object> get props => [];
}

class BatchLossSearchListLoaded extends BatchLossSearchState {
  final List<BatchLossEntity> batchLossSearchList;

  const BatchLossSearchListLoaded({required this.batchLossSearchList});

  @override
  List<Object> get props => [batchLossSearchList];
}
