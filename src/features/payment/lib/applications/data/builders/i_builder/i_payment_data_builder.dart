import 'package:payment/applications/data/models/payment_delete_data.dart';
import 'package:payment/applications/data/models/payment_form_data.dart';
import 'package:payment/domain/entities/payment_entity.dart';

abstract class IPaymentDataBuilder {
  /// Builds form data for saving or updating
  PaymentFormData? buildFormData({
    required PaymentEntity? paymentEntity,
  });

  /// Builds delete request data
  PaymentDeleteData? buildDeleteData({
    required String? paymentId,
  });
}
