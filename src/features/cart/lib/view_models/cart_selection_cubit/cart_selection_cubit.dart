import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:cart/domain/entities/cart_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:cart/constants/cart_router_path_const.dart';

// Cart selection state class
part 'cart_selection_state.dart';

// Start Cart Selection Cubit from here
class CartSelectionCubit extends Cubit<CartSelectionState>
    implements Disposable {
  CartSelectionCubit() : super(CartSelectInitial());

  void selectCart({required CartEntity cartEntity}) {
    debugPrint('SelectCartCubit | selectCart | ${cartEntity.toString()}');
    emit(CartSelected(cartEntity));
  }

  void unSelectCart() => emit(CartUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
