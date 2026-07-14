import 'package:cash/applications/data/models/cash_delete_data.dart';
import 'package:cash/applications/data/models/cash_form_data.dart';
import 'package:cash/domain/entities/cash_entity.dart';

import 'i_builder/i_cash_data_builder.dart';

class CashDataBuilder implements ICashDataBuilder {
  const CashDataBuilder();

  @override
  CashFormData? buildFormData({
    required CashEntity? cashEntity,
    required String? shopId,
    required String? branchId,
  }) {
    if (cashEntity == null ||
        shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty) {
      return null;
    }

    return CashFormData(
      cashEntity: cashEntity,
      shopId: shopId,
      branchId: branchId,
    );
  }

  @override
  CashDeleteData? buildDeleteData({
    required String? cashId,
    required String? shopId,
    required String? branchId,
  }) {
    if (cashId == null ||
        shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty) {
      return null;
    }

    return CashDeleteData(
      cashId: cashId,
      shopId: shopId,
      branchId: branchId,
    );
  }
}
