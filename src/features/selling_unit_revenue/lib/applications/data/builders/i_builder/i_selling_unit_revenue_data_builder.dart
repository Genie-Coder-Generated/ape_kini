import 'package:selling_unit_revenue/applications/data/models/selling_unit_revenue_delete_data.dart';
import 'package:selling_unit_revenue/applications/data/models/selling_unit_revenue_form_data.dart';
import 'package:selling_unit_revenue/domain/entities/selling_unit_revenue_entity.dart';

abstract class ISellingUnitRevenueDataBuilder {
  /// Builds form data for saving or updating
  SellingUnitRevenueFormData? buildFormData({
    required SellingUnitRevenueEntity? sellingUnitRevenueEntity,
    required String? shopId,
    required String? productId,
  });

  /// Builds delete request data
  SellingUnitRevenueDeleteData? buildDeleteData({
    required String? sellingUnitRevenueId,
    required String? shopId,
    required String? productId,
  });
}
