import 'package:payment/data/models/payment_model.dart';
import 'package:payment/domain/entities/payment_entity.dart';

extension PaymentModelToEntity on PaymentModel {
  PaymentEntity toEntity() {
    return PaymentEntity(
        referenceId: referenceId,
        id: id,
        amount: amount,
        createdAt: createdAt,
        paidAt: paidAt,
        shop: shop,
        paidBy: paidBy,
        sellerType: sellerType,
        purpose: purpose,
        paymentStatus: paymentStatus,
        referenceLabel: referenceLabel,
        currency: currency,
        invoiceUrl: invoiceUrl);
  }
}

extension PaymentEntityToModel on PaymentEntity {
  PaymentModel toModel() {
    return PaymentModel(
        referenceId: referenceId,
        id: id,
        amount: amount,
        createdAt: createdAt,
        paidAt: paidAt,
        shop: shop,
        paidBy: paidBy,
        sellerType: sellerType,
        purpose: purpose,
        paymentStatus: paymentStatus,
        referenceLabel: referenceLabel,
        currency: currency,
        invoiceUrl: invoiceUrl);
  }
}
