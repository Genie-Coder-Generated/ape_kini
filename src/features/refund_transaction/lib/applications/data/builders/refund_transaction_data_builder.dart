import 'package:refund_transaction/applications/data/models/refund_transaction_delete_data.dart';
import 'package:refund_transaction/applications/data/models/refund_transaction_form_data.dart';
import 'package:refund_transaction/domain/entities/refund_transaction_entity.dart';

import 'i_builder/i_refund_transaction_data_builder.dart';

class RefundTransactionDataBuilder implements IRefundTransactionDataBuilder {
  const RefundTransactionDataBuilder();

  @override
  RefundTransactionFormData? buildFormData({
    required RefundTransactionEntity? refundTransactionEntity,
    required String? shopId,
    required String? branchId,
  }) {
    if (refundTransactionEntity == null ||
        shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty) {
      return null;
    }

    return RefundTransactionFormData(
      refundTransactionEntity: refundTransactionEntity,
      shopId: shopId,
      branchId: branchId,
    );
  }

  @override
  RefundTransactionDeleteData? buildDeleteData({
    required String? refundTransactionId,
    required String? shopId,
    required String? branchId,
  }) {
    if (refundTransactionId == null ||
        shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty) {
      return null;
    }

    return RefundTransactionDeleteData(
      refundTransactionId: refundTransactionId,
      shopId: shopId,
      branchId: branchId,
    );
  }
}
