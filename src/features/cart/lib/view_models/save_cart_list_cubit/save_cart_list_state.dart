part of 'save_cart_list_cubit.dart';

abstract class SaveCartListState extends Equatable {
  const SaveCartListState();
}

class SaveCartListInitial extends SaveCartListState {
  @override
  List<Object> get props => [];
}

class CartSaving extends SaveCartListState {
  @override
  List<Object?> get props => [];
}

class CartSaved extends SaveCartListState {
  final String? cartId;

  const CartSaved({this.cartId});
  @override
  List<Object?> get props => [cartId];
}

class CartListSaving extends SaveCartListState {
  @override
  List<Object?> get props => [];
}

class CartListSaved extends SaveCartListState {
  @override
  List<Object?> get props => [];
}

class CartSavingFailed extends SaveCartListState {
  final String message;

  const CartSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class CartSubmissionFailed extends SaveCartListState {
  final String message;

  const CartSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
