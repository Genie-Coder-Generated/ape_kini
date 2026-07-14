import 'package:refund_transaction/applications/data/models/refund_transaction_delete_data.dart';
import 'package:refund_transaction/applications/data/models/refund_transaction_form_data.dart';
import 'package:refund_transaction/domain/entities/refund_transaction_entity.dart';

abstract class IRefundTransactionDataBuilder {
  /// Builds form data for saving or updating
  RefundTransactionFormData? buildFormData({
    required RefundTransactionEntity? refundTransactionEntity,
    required String? shopId,
    required String? branchId,
  });

  /// Builds delete request data
  RefundTransactionDeleteData? buildDeleteData({
    required String? refundTransactionId,
    required String? shopId,
    required String? branchId,
  });
}
