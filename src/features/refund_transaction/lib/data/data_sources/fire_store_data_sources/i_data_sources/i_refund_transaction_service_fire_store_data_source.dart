import 'package:refund_transaction/data/models/refund_transaction_model.dart';
import 'package:refund_transaction/domain/entities/refund_transaction_entity.dart';

abstract class IRefundTransactionServiceFireStoreDataSource {
  Future<String?> saveRefundTransaction({
    required RefundTransactionModel refundTransaction,
    required String shopId,
    required String branchId,
  });

  Future<bool> updateRefundTransaction({
    required RefundTransactionModel refundTransaction,
    required String shopId,
    required String branchId,
  });

  Future<bool> deleteRefundTransaction({
    required String refundTransactionId,
    required String shopId,
    required String branchId,
  });

  Future<RefundTransactionEntity?> getRefundTransaction({
    required String refundTransactionId,
    required String shopId,
    required String branchId,
  });

  Future<List<RefundTransactionEntity>?> getAllRefundTransactions({
    required String shopId,
    required String branchId,
  });
}
