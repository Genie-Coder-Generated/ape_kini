import 'package:selling_unit_revenue/applications/data/models/selling_unit_revenue_delete_data.dart';
import 'package:selling_unit_revenue/applications/data/models/selling_unit_revenue_form_data.dart';
import 'package:selling_unit_revenue/domain/entities/selling_unit_revenue_entity.dart';

import 'i_builder/i_selling_unit_revenue_data_builder.dart';

class SellingUnitRevenueDataBuilder implements ISellingUnitRevenueDataBuilder {
  const SellingUnitRevenueDataBuilder();

  @override
  SellingUnitRevenueFormData? buildFormData({
    required SellingUnitRevenueEntity? sellingUnitRevenueEntity,
    required String? shopId,
    required String? productId,
  }) {
    if (sellingUnitRevenueEntity == null ||
        shopId == null ||
        shopId.isEmpty ||
        productId == null ||
        productId.isEmpty) {
      return null;
    }

    return SellingUnitRevenueFormData(
      sellingUnitRevenueEntity: sellingUnitRevenueEntity,
      shopId: shopId,
      productId: productId,
    );
  }

  @override
  SellingUnitRevenueDeleteData? buildDeleteData({
    required String? sellingUnitRevenueId,
    required String? shopId,
    required String? productId,
  }) {
    if (sellingUnitRevenueId == null ||
        shopId == null ||
        shopId.isEmpty ||
        productId == null ||
        productId.isEmpty) {
      return null;
    }

    return SellingUnitRevenueDeleteData(
      sellingUnitRevenueId: sellingUnitRevenueId,
      shopId: shopId,
      productId: productId,
    );
  }
}
