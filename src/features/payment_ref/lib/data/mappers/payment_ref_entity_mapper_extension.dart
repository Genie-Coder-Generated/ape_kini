import 'package:payment_ref/data/models/payment_ref_model.dart';
import 'package:payment_ref/domain/entities/payment_ref_entity.dart';

extension PaymentRefModelToEntity on PaymentRefModel {
  PaymentRefEntity toEntity() {
    return PaymentRefEntity(
        id: id,
        paymentId: paymentId,
        referenceId: referenceId,
        referenceLabel: referenceLabel,
        amount: amount,
        createdAt: createdAt,
        purpose: purpose,
        paymentStatus: paymentStatus);
  }
}

extension PaymentRefEntityToModel on PaymentRefEntity {
  PaymentRefModel toModel() {
    return PaymentRefModel(
        id: id,
        paymentId: paymentId,
        referenceId: referenceId,
        referenceLabel: referenceLabel,
        amount: amount,
        createdAt: createdAt,
        purpose: purpose,
        paymentStatus: paymentStatus);
  }
}
