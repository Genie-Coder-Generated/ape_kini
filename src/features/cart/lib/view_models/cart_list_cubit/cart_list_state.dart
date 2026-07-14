part of 'cart_list_cubit.dart';

abstract class CartListState extends Equatable {
  const CartListState();
}

class CartListInitial extends CartListState {
  @override
  List<Object> get props => [];
}

class CartListLoading extends CartListState {
  @override
  List<Object?> get props => [];
}

class CartListEmpty extends CartListState {
  @override
  List<Object> get props => [];
}

class CartListLoaded extends CartListState {
  final List<CartEntity> cartList;

  const CartListLoaded({required this.cartList});

  @override
  List<Object> get props => [cartList];
}

class CartListLoadingFailed extends CartListState {
  final String message;

  const CartListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
