import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:cart/domain/entities/cart_entity.dart';
import 'package:cart/applications/data/models/cart_list_query.dart';
import 'package:cart/cart.dart';

// ----- Cart List Cubit state ------
part 'cart_list_state.dart';

// Cart List Cubit
class CartListCubit extends Cubit<CartListState> {
  CartListCubit({required this.getStreamAllCarts}) : super(CartListInitial());

  final GetStreamAllCarts getStreamAllCarts;

  // -------- Load Stream Cart List --------
  void loadAllCarts() {
    debugPrint('CartCubit | loadAllCarts | ');
    getStreamAllCarts.loadStreamData(
      params: CartListQuery(),
      onLoading: () => emit(CartListLoading()),
      onEmpty: () => emit(CartListEmpty()),
      onSuccess: (cartList) => emit(CartListLoaded(cartList: cartList)),
      onFailed: (message) => emit(CartListLoadingFailed(message: message)),
    );
  }
}
