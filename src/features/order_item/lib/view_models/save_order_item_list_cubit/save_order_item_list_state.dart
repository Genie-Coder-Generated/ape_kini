part of 'save_order_item_list_cubit.dart';

abstract class SaveOrderItemListState extends Equatable {
  const SaveOrderItemListState();
}

class SaveOrderItemListInitial extends SaveOrderItemListState {
  @override
  List<Object> get props => [];
}

class OrderItemSaving extends SaveOrderItemListState {
  @override
  List<Object?> get props => [];
}

class OrderItemSaved extends SaveOrderItemListState {
  final String? orderItemId;

  const OrderItemSaved({this.orderItemId});
  @override
  List<Object?> get props => [orderItemId];
}

class OrderItemListSaving extends SaveOrderItemListState {
  @override
  List<Object?> get props => [];
}

class OrderItemListSaved extends SaveOrderItemListState {
  @override
  List<Object?> get props => [];
}

class OrderItemSavingFailed extends SaveOrderItemListState {
  final String message;

  const OrderItemSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class OrderItemSubmissionFailed extends SaveOrderItemListState {
  final String message;

  const OrderItemSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
