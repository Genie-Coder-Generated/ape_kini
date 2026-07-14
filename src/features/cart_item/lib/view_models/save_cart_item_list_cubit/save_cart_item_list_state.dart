part of 'save_cart_item_list_cubit.dart';

abstract class SaveCartItemListState extends Equatable {
  const SaveCartItemListState();
}

class SaveCartItemListInitial extends SaveCartItemListState {
  @override
  List<Object> get props => [];
}

class CartItemSaving extends SaveCartItemListState {
  @override
  List<Object?> get props => [];
}

class CartItemSaved extends SaveCartItemListState {
  final String? cartItemId;

  const CartItemSaved({this.cartItemId});
  @override
  List<Object?> get props => [cartItemId];
}

class CartItemListSaving extends SaveCartItemListState {
  @override
  List<Object?> get props => [];
}

class CartItemListSaved extends SaveCartItemListState {
  @override
  List<Object?> get props => [];
}

class CartItemSavingFailed extends SaveCartItemListState {
  final String message;

  const CartItemSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class CartItemSubmissionFailed extends SaveCartItemListState {
  final String message;

  const CartItemSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
