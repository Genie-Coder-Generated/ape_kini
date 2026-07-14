import 'package:cart_item/applications/data/models/cart_item_delete_data.dart';
import 'package:cart_item/applications/data/models/cart_item_form_data.dart';
import 'package:cart_item/domain/entities/cart_item_entity.dart';

abstract class ICartItemDataBuilder {
  /// Builds form data for saving or updating
  CartItemFormData? buildFormData({
    required CartItemEntity? cartItemEntity,
    required String? shopId,
  });

  /// Builds delete request data
  CartItemDeleteData? buildDeleteData({
    required String? cartItemId,
    required String? shopId,
  });
}
