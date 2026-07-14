import 'package:payment_transaction/data/models/payment_transaction_model.dart';
import 'package:payment_transaction/domain/entities/payment_transaction_entity.dart';

abstract class IPaymentTransactionServiceFireStoreDataSource {
  Future<String?> savePaymentTransaction({
    required PaymentTransactionModel paymentTransaction,
    required String paymentId,
  });

  Future<bool> updatePaymentTransaction({
    required PaymentTransactionModel paymentTransaction,
    required String paymentId,
  });

  Future<bool> deletePaymentTransaction({
    required String paymentTransactionId,
    required String paymentId,
  });

  Future<PaymentTransactionEntity?> getPaymentTransaction({
    required String paymentTransactionId,
    required String paymentId,
  });

  Stream<List<PaymentTransactionEntity>>? getStreamAllPaymentTransactions({
    required String paymentId,
  });
}
