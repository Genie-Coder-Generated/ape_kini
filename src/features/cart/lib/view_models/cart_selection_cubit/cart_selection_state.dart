part of 'cart_selection_cubit.dart';

abstract class CartSelectionState extends Equatable {
  const CartSelectionState();
}

class CartSelectInitial extends CartSelectionState {
  @override
  List<Object> get props => [];
}

class CartSelected extends CartSelectionState {
  final CartEntity cartEntity;

  const CartSelected(this.cartEntity);

  @override
  List<Object> get props => [cartEntity];
}

class CartUnSelect extends CartSelectionState {
  @override
  List<Object> get props => [];
}
