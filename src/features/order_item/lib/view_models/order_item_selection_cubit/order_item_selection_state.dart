part of 'order_item_selection_cubit.dart';

abstract class OrderItemSelectionState extends Equatable {
  const OrderItemSelectionState();
}

class OrderItemSelectInitial extends OrderItemSelectionState {
  @override
  List<Object> get props => [];
}

class OrderItemSelected extends OrderItemSelectionState {
  final OrderItemEntity orderItemEntity;

  const OrderItemSelected(this.orderItemEntity);

  @override
  List<Object> get props => [orderItemEntity];
}

class OrderItemUnSelect extends OrderItemSelectionState {
  @override
  List<Object> get props => [];
}
