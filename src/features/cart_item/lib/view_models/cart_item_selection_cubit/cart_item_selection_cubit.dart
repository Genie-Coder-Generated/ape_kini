import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:cart_item/domain/entities/cart_item_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:cart_item/constants/cart_item_router_path_const.dart';

// CartItem selection state class
part 'cart_item_selection_state.dart';

// Start CartItem Selection Cubit from here
class CartItemSelectionCubit extends Cubit<CartItemSelectionState>
    implements Disposable {
  CartItemSelectionCubit() : super(CartItemSelectInitial());

  void selectCartItem({required CartItemEntity cartItemEntity}) {
    debugPrint(
        'SelectCartItemCubit | selectCartItem | ${cartItemEntity.toString()}');
    emit(CartItemSelected(cartItemEntity));
  }

  void unSelectCartItem() => emit(CartItemUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
