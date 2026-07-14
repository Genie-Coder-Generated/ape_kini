part of 'order_list_cubit.dart';

abstract class OrderListState extends Equatable {
  const OrderListState();
}

class OrderListInitial extends OrderListState {
  @override
  List<Object> get props => [];
}

class OrderListLoading extends OrderListState {
  @override
  List<Object?> get props => [];
}

class OrderListEmpty extends OrderListState {
  @override
  List<Object> get props => [];
}

class OrderListLoaded extends OrderListState {
  final List<OrderEntity> orderList;

  const OrderListLoaded({required this.orderList});

  @override
  List<Object> get props => [orderList];
}

class OrderListLoadingFailed extends OrderListState {
  final String message;

  const OrderListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
