part of 'order_item_list_cubit.dart';

abstract class OrderItemListState extends Equatable {
  const OrderItemListState();
}

class OrderItemListInitial extends OrderItemListState {
  @override
  List<Object> get props => [];
}

class OrderItemListLoading extends OrderItemListState {
  @override
  List<Object?> get props => [];
}

class OrderItemListEmpty extends OrderItemListState {
  @override
  List<Object> get props => [];
}

class OrderItemListLoaded extends OrderItemListState {
  final List<OrderItemEntity> orderItemList;

  const OrderItemListLoaded({required this.orderItemList});

  @override
  List<Object> get props => [orderItemList];
}

class OrderItemListLoadingFailed extends OrderItemListState {
  final String message;

  const OrderItemListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
