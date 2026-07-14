part of 'delivery_history_list_cubit.dart';

abstract class DeliveryHistoryListState extends Equatable {
  const DeliveryHistoryListState();
}

class DeliveryHistoryListInitial extends DeliveryHistoryListState {
  @override
  List<Object> get props => [];
}

class DeliveryHistoryListLoading extends DeliveryHistoryListState {
  @override
  List<Object?> get props => [];
}

class DeliveryHistoryListEmpty extends DeliveryHistoryListState {
  @override
  List<Object> get props => [];
}

class DeliveryHistoryListLoaded extends DeliveryHistoryListState {
  final List<DeliveryHistoryEntity> deliveryHistoryList;

  const DeliveryHistoryListLoaded({required this.deliveryHistoryList});

  @override
  List<Object> get props => [deliveryHistoryList];
}

class DeliveryHistoryListLoadingFailed extends DeliveryHistoryListState {
  final String message;

  const DeliveryHistoryListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
