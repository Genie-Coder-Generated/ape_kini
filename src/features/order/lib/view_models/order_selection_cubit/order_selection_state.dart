part of 'order_selection_cubit.dart';

abstract class OrderSelectionState extends Equatable {
  const OrderSelectionState();
}

class OrderSelectInitial extends OrderSelectionState {
  @override
  List<Object> get props => [];
}

class OrderSelected extends OrderSelectionState {
  final OrderEntity orderEntity;

  const OrderSelected(this.orderEntity);

  @override
  List<Object> get props => [orderEntity];
}

class OrderUnSelect extends OrderSelectionState {
  @override
  List<Object> get props => [];
}
