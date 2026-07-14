import 'package:payment_ref/applications/data/models/payment_ref_delete_data.dart';
import 'package:payment_ref/applications/data/models/payment_ref_form_data.dart';
import 'package:payment_ref/domain/entities/payment_ref_entity.dart';

import 'i_builder/i_payment_ref_data_builder.dart';

class PaymentRefDataBuilder implements IPaymentRefDataBuilder {
  const PaymentRefDataBuilder();

  @override
  PaymentRefFormData? buildFormData({
    required PaymentRefEntity? paymentRefEntity,
    required String? shopId,
  }) {
    if (paymentRefEntity == null || shopId == null || shopId.isEmpty) {
      return null;
    }

    return PaymentRefFormData(
      paymentRefEntity: paymentRefEntity,
      shopId: shopId,
    );
  }

  @override
  PaymentRefDeleteData? buildDeleteData({
    required String? paymentRefId,
    required String? shopId,
  }) {
    if (paymentRefId == null || shopId == null || shopId.isEmpty) {
      return null;
    }

    return PaymentRefDeleteData(
      paymentRefId: paymentRefId,
      shopId: shopId,
    );
  }
}
