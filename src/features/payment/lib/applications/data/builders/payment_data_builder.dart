import 'package:payment/applications/data/models/payment_delete_data.dart';
import 'package:payment/applications/data/models/payment_form_data.dart';
import 'package:payment/domain/entities/payment_entity.dart';

import 'i_builder/i_payment_data_builder.dart';

class PaymentDataBuilder implements IPaymentDataBuilder {
  const PaymentDataBuilder();

  @override
  PaymentFormData? buildFormData({
    required PaymentEntity? paymentEntity,
  }) {
    if (paymentEntity == null) {
      return null;
    }

    return PaymentFormData(
      paymentEntity: paymentEntity,
    );
  }

  @override
  PaymentDeleteData? buildDeleteData({
    required String? paymentId,
  }) {
    if (paymentId == null) {
      return null;
    }

    return PaymentDeleteData(
      paymentId: paymentId,
    );
  }
}
