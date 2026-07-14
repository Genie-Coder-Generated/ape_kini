part of 'save_order_list_cubit.dart';

abstract class SaveOrderListState extends Equatable {
  const SaveOrderListState();
}

class SaveOrderListInitial extends SaveOrderListState {
  @override
  List<Object> get props => [];
}

class OrderSaving extends SaveOrderListState {
  @override
  List<Object?> get props => [];
}

class OrderSaved extends SaveOrderListState {
  final String? orderId;

  const OrderSaved({this.orderId});
  @override
  List<Object?> get props => [orderId];
}

class OrderListSaving extends SaveOrderListState {
  @override
  List<Object?> get props => [];
}

class OrderListSaved extends SaveOrderListState {
  @override
  List<Object?> get props => [];
}

class OrderSavingFailed extends SaveOrderListState {
  final String message;

  const OrderSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class OrderSubmissionFailed extends SaveOrderListState {
  final String message;

  const OrderSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
