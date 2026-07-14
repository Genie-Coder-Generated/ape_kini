part of 'delivery_item_list_cubit.dart';

abstract class DeliveryItemListState extends Equatable {
  const DeliveryItemListState();
}

class DeliveryItemListInitial extends DeliveryItemListState {
  @override
  List<Object> get props => [];
}

class DeliveryItemListLoading extends DeliveryItemListState {
  @override
  List<Object?> get props => [];
}

class DeliveryItemListEmpty extends DeliveryItemListState {
  @override
  List<Object> get props => [];
}

class DeliveryItemListLoaded extends DeliveryItemListState {
  final List<DeliveryItemEntity> deliveryItemList;

  const DeliveryItemListLoaded({required this.deliveryItemList});

  @override
  List<Object> get props => [deliveryItemList];
}

class DeliveryItemListLoadingFailed extends DeliveryItemListState {
  final String message;

  const DeliveryItemListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
