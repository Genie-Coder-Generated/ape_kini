import 'package:cart/applications/data/models/cart_delete_data.dart';
import 'package:cart/applications/data/models/cart_form_data.dart';
import 'package:cart/domain/entities/cart_entity.dart';

abstract class ICartDataBuilder {
  /// Builds form data for saving or updating
  CartFormData? buildFormData({
    required CartEntity? cartEntity,
  });

  /// Builds delete request data
  CartDeleteData? buildDeleteData({
    required String? cartId,
  });
}
