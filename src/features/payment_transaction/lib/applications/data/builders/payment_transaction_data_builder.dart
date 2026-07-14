import 'package:payment_transaction/applications/data/models/payment_transaction_delete_data.dart';
import 'package:payment_transaction/applications/data/models/payment_transaction_form_data.dart';
import 'package:payment_transaction/domain/entities/payment_transaction_entity.dart';

import 'i_builder/i_payment_transaction_data_builder.dart';

class PaymentTransactionDataBuilder implements IPaymentTransactionDataBuilder {
  const PaymentTransactionDataBuilder();

  @override
  PaymentTransactionFormData? buildFormData({
    required PaymentTransactionEntity? paymentTransactionEntity,
    required String? paymentId,
  }) {
    if (paymentTransactionEntity == null ||
        paymentId == null ||
        paymentId.isEmpty) {
      return null;
    }

    return PaymentTransactionFormData(
      paymentTransactionEntity: paymentTransactionEntity,
      paymentId: paymentId,
    );
  }

  @override
  PaymentTransactionDeleteData? buildDeleteData({
    required String? paymentTransactionId,
    required String? paymentId,
  }) {
    if (paymentTransactionId == null ||
        paymentId == null ||
        paymentId.isEmpty) {
      return null;
    }

    return PaymentTransactionDeleteData(
      paymentTransactionId: paymentTransactionId,
      paymentId: paymentId,
    );
  }
}
