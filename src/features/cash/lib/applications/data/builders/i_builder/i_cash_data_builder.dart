import 'package:cash/applications/data/models/cash_delete_data.dart';
import 'package:cash/applications/data/models/cash_form_data.dart';
import 'package:cash/domain/entities/cash_entity.dart';

abstract class ICashDataBuilder {
  /// Builds form data for saving or updating
  CashFormData? buildFormData({
    required CashEntity? cashEntity,
    required String? shopId,
    required String? branchId,
  });

  /// Builds delete request data
  CashDeleteData? buildDeleteData({
    required String? cashId,
    required String? shopId,
    required String? branchId,
  });
}
