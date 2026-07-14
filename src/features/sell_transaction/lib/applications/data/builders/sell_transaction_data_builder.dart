import 'package:sell_transaction/applications/data/models/sell_transaction_delete_data.dart';
import 'package:sell_transaction/applications/data/models/sell_transaction_form_data.dart';
import 'package:sell_transaction/domain/entities/sell_transaction_entity.dart';

import 'i_builder/i_sell_transaction_data_builder.dart';

class SellTransactionDataBuilder implements ISellTransactionDataBuilder {
  const SellTransactionDataBuilder();

  @override
  SellTransactionFormData? buildFormData({
    required SellTransactionEntity? sellTransactionEntity,
    required String? shopId,
    required String? branchId,
  }) {
    if (sellTransactionEntity == null ||
        shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty) {
      return null;
    }

    return SellTransactionFormData(
      sellTransactionEntity: sellTransactionEntity,
      shopId: shopId,
      branchId: branchId,
    );
  }

  @override
  SellTransactionDeleteData? buildDeleteData({
    required String? sellTransactionId,
    required String? shopId,
    required String? branchId,
  }) {
    if (sellTransactionId == null ||
        shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty) {
      return null;
    }

    return SellTransactionDeleteData(
      sellTransactionId: sellTransactionId,
      shopId: shopId,
      branchId: branchId,
    );
  }
}
