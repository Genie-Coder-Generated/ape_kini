import 'package:shop/applications/data/models/shop_delete_data.dart';
import 'package:shop/applications/data/models/shop_form_data.dart';
import 'package:shop/domain/entities/shop_entity.dart';

abstract class IShopDataBuilder {
  /// Builds form data for saving or updating
  ShopFormData? buildFormData({
    required ShopEntity? shopEntity,
  });

  /// Builds delete request data
  ShopDeleteData? buildDeleteData({
    required String? shopId,
  });
}
