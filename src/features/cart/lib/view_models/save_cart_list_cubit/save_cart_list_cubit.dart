import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:cart/cart.dart';
import 'package:cart/applications/managers/cart_data_manager.dart';
import 'package:cart/domain/entities/cart_entity.dart';
import 'package:cart/applications/data/models/cart_form_data.dart';

// Cart save list item state
part 'save_cart_list_state.dart';

// Start Cart Save List Item Cubit from here
class SaveCartListCubit extends Cubit<SaveCartListState> {
  SaveCartListCubit({
    required this.cartDataManager,
  }) : super(SaveCartListInitial());

  final CartDataManager cartDataManager;

  Future<void> saveCarts({required List<CartEntity> carts}) async {
    emit(CartListSaving());

    for (var cartEntity in carts) {
      emit(CartSaving());

      final CartFormData cartFormData = CartFormData(
        cartEntity: cartEntity,
      );

      cartDataManager.saveCartInfo(cartFormData: cartFormData);
    }

    emit(CartListSaved());
  }
}
