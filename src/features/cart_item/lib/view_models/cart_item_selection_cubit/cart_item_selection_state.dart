part of 'cart_item_selection_cubit.dart';

abstract class CartItemSelectionState extends Equatable {
  const CartItemSelectionState();
}

class CartItemSelectInitial extends CartItemSelectionState {
  @override
  List<Object> get props => [];
}

class CartItemSelected extends CartItemSelectionState {
  final CartItemEntity cartItemEntity;

  const CartItemSelected(this.cartItemEntity);

  @override
  List<Object> get props => [cartItemEntity];
}

class CartItemUnSelect extends CartItemSelectionState {
  @override
  List<Object> get props => [];
}
