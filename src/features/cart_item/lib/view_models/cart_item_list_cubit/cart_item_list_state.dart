part of 'cart_item_list_cubit.dart';

abstract class CartItemListState extends Equatable {
  const CartItemListState();
}

class CartItemListInitial extends CartItemListState {
  @override
  List<Object> get props => [];
}

class CartItemListLoading extends CartItemListState {
  @override
  List<Object?> get props => [];
}

class CartItemListEmpty extends CartItemListState {
  @override
  List<Object> get props => [];
}

class CartItemListLoaded extends CartItemListState {
  final List<CartItemEntity> cartItemList;

  const CartItemListLoaded({required this.cartItemList});

  @override
  List<Object> get props => [cartItemList];
}

class CartItemListLoadingFailed extends CartItemListState {
  final String message;

  const CartItemListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
