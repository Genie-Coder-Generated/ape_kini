import 'package:payment_ref/applications/data/models/payment_ref_delete_data.dart';
import 'package:payment_ref/applications/data/models/payment_ref_form_data.dart';
import 'package:payment_ref/domain/entities/payment_ref_entity.dart';

abstract class IPaymentRefDataBuilder {
  /// Builds form data for saving or updating
  PaymentRefFormData? buildFormData({
    required PaymentRefEntity? paymentRefEntity,
    required String? shopId,
  });

  /// Builds delete request data
  PaymentRefDeleteData? buildDeleteData({
    required String? paymentRefId,
    required String? shopId,
  });
}
