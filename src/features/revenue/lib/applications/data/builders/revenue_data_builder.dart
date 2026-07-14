import 'package:revenue/applications/data/models/revenue_delete_data.dart';
import 'package:revenue/applications/data/models/revenue_form_data.dart';
import 'package:revenue/domain/entities/revenue_entity.dart';

import 'i_builder/i_revenue_data_builder.dart';

class RevenueDataBuilder implements IRevenueDataBuilder {
  const RevenueDataBuilder();

  @override
  RevenueFormData? buildFormData({
    required RevenueEntity? revenueEntity,
    required String? shopId,
    required String? branchId,
  }) {
    if (revenueEntity == null ||
        shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty) {
      return null;
    }

    return RevenueFormData(
      revenueEntity: revenueEntity,
      shopId: shopId,
      branchId: branchId,
    );
  }

  @override
  RevenueDeleteData? buildDeleteData({
    required String? revenueId,
    required String? shopId,
    required String? branchId,
  }) {
    if (revenueId == null ||
        shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty) {
      return null;
    }

    return RevenueDeleteData(
      revenueId: revenueId,
      shopId: shopId,
      branchId: branchId,
    );
  }
}
