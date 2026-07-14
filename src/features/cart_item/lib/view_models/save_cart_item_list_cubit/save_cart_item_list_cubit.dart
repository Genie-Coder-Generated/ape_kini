import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:cart_item/cart_item.dart';
import 'package:cart_item/applications/managers/cart_item_data_manager.dart';
import 'package:cart_item/domain/entities/cart_item_entity.dart';
import 'package:cart_item/applications/data/models/cart_item_form_data.dart';

import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';

// CartItem save list item state
part 'save_cart_item_list_state.dart';

// Start CartItem Save List Item Cubit from here
class SaveCartItemListCubit extends Cubit<SaveCartItemListState> {
  SaveCartItemListCubit({
    required this.cartItemDataManager,
    required this.shopSelectionCubit,
  }) : super(SaveCartItemListInitial());

  final ShopSelectionCubit shopSelectionCubit;

  final CartItemDataManager cartItemDataManager;

  Future<void> saveCartItems({required List<CartItemEntity> cartItems}) async {
    emit(CartItemListSaving());

    final String? shopId = shopSelectionCubit.selectedShop?.id;

    if (shopId == null || shopId.isEmpty) {
      emit(CartItemSubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var cartItemEntity in cartItems) {
      emit(CartItemSaving());

      final CartItemFormData cartItemFormData = CartItemFormData(
        cartItemEntity: cartItemEntity,
        shopId: shopId,
      );

      cartItemDataManager.saveCartItemInfo(cartItemFormData: cartItemFormData);
    }

    emit(CartItemListSaved());
  }
}
