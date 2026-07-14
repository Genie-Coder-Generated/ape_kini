import 'package:payment_transaction/applications/data/models/payment_transaction_delete_data.dart';
import 'package:payment_transaction/applications/data/models/payment_transaction_form_data.dart';
import 'package:payment_transaction/domain/entities/payment_transaction_entity.dart';

abstract class IPaymentTransactionDataBuilder {
  /// Builds form data for saving or updating
  PaymentTransactionFormData? buildFormData({
    required PaymentTransactionEntity? paymentTransactionEntity,
    required String? paymentId,
  });

  /// Builds delete request data
  PaymentTransactionDeleteData? buildDeleteData({
    required String? paymentTransactionId,
    required String? paymentId,
  });
}
