import 'package:revenue/applications/data/models/revenue_delete_data.dart';
import 'package:revenue/applications/data/models/revenue_form_data.dart';
import 'package:revenue/domain/entities/revenue_entity.dart';

abstract class IRevenueDataBuilder {
  /// Builds form data for saving or updating
  RevenueFormData? buildFormData({
    required RevenueEntity? revenueEntity,
    required String? shopId,
    required String? branchId,
  });

  /// Builds delete request data
  RevenueDeleteData? buildDeleteData({
    required String? revenueId,
    required String? shopId,
    required String? branchId,
  });
}
