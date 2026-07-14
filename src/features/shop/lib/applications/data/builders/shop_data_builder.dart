import 'package:shop/applications/data/models/shop_delete_data.dart';
import 'package:shop/applications/data/models/shop_form_data.dart';
import 'package:shop/domain/entities/shop_entity.dart';

import 'i_builder/i_shop_data_builder.dart';

class ShopDataBuilder implements IShopDataBuilder {
  const ShopDataBuilder();

  @override
  ShopFormData? buildFormData({
    required ShopEntity? shopEntity,
  }) {
    if (shopEntity == null) {
      return null;
    }

    return ShopFormData(
      shopEntity: shopEntity,
    );
  }

  @override
  ShopDeleteData? buildDeleteData({
    required String? shopId,
  }) {
    if (shopId == null) {
      return null;
    }

    return ShopDeleteData(
      shopId: shopId,
    );
  }
}
