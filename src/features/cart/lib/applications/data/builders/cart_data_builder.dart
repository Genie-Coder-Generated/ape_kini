import 'package:cart/applications/data/models/cart_delete_data.dart';
import 'package:cart/applications/data/models/cart_form_data.dart';
import 'package:cart/domain/entities/cart_entity.dart';

import 'i_builder/i_cart_data_builder.dart';

class CartDataBuilder implements ICartDataBuilder {
  const CartDataBuilder();

  @override
  CartFormData? buildFormData({
    required CartEntity? cartEntity,
  }) {
    if (cartEntity == null) {
      return null;
    }

    return CartFormData(
      cartEntity: cartEntity,
    );
  }

  @override
  CartDeleteData? buildDeleteData({
    required String? cartId,
  }) {
    if (cartId == null) {
      return null;
    }

    return CartDeleteData(
      cartId: cartId,
    );
  }
}
