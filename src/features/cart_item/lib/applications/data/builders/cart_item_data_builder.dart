import 'package:cart_item/applications/data/models/cart_item_delete_data.dart';
import 'package:cart_item/applications/data/models/cart_item_form_data.dart';
import 'package:cart_item/domain/entities/cart_item_entity.dart';

import 'i_builder/i_cart_item_data_builder.dart';

class CartItemDataBuilder implements ICartItemDataBuilder {
  const CartItemDataBuilder();

  @override
  CartItemFormData? buildFormData({
    required CartItemEntity? cartItemEntity,
    required String? shopId,
  }) {
    if (cartItemEntity == null || shopId == null || shopId.isEmpty) {
      return null;
    }

    return CartItemFormData(
      cartItemEntity: cartItemEntity,
      shopId: shopId,
    );
  }

  @override
  CartItemDeleteData? buildDeleteData({
    required String? cartItemId,
    required String? shopId,
  }) {
    if (cartItemId == null || shopId == null || shopId.isEmpty) {
      return null;
    }

    return CartItemDeleteData(
      cartItemId: cartItemId,
      shopId: shopId,
    );
  }
}
