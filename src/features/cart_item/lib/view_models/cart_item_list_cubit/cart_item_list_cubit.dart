import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:cart_item/domain/entities/cart_item_entity.dart';
import 'package:cart_item/applications/data/models/cart_item_list_query.dart';
import 'package:cart_item/cart_item.dart';

// ----- CartItem List Cubit state ------
part 'cart_item_list_state.dart';

// CartItem List Cubit
class CartItemListCubit extends Cubit<CartItemListState> {
  CartItemListCubit(
      {required this.shopSelectionCubit, required this.getStreamAllCartItems})
      : super(CartItemListInitial());

  final GetStreamAllCartItems getStreamAllCartItems;

  final ShopSelectionCubit shopSelectionCubit;

  // -------- Load Stream CartItem List --------
  void loadAllCartItems() {
    String? shopId = getShopId();
    debugPrint('CartItemCubit | loadAllCartItems | ');
    getStreamAllCartItems.loadStreamData(
      params: CartItemListQuery(
        shopId: shopId,
      ),
      onLoading: () => emit(CartItemListLoading()),
      onEmpty: () => emit(CartItemListEmpty()),
      onSuccess: (cartItemList) =>
          emit(CartItemListLoaded(cartItemList: cartItemList)),
      onFailed: (message) => emit(CartItemListLoadingFailed(message: message)),
    );
  }

  // Uses Selection Cubit to get Selected ID

  String? getShopId() {
    if (shopSelectionCubit.state is ShopSelected) {
      return (shopSelectionCubit.state as ShopSelected).shopEntity.id;
    }
    return null;
  }
}
