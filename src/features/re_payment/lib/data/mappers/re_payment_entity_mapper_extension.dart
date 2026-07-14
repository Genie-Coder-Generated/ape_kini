import 'package:re_payment/data/models/re_payment_model.dart';
import 'package:re_payment/domain/entities/re_payment_entity.dart';

extension RePaymentModelToEntity on RePaymentModel {
  RePaymentEntity toEntity() {
    return RePaymentEntity(
        transactionId: transactionId,
        linkedDueId: linkedDueId,
        id: id,
        receiptUrl: receiptUrl,
        note: note,
        amount: amount,
        createdAt: createdAt,
        updatedAt: updatedAt,
        receivedBy: receivedBy,
        paymentMethod: paymentMethod);
  }
}

extension RePaymentEntityToModel on RePaymentEntity {
  RePaymentModel toModel() {
    return RePaymentModel(
        transactionId: transactionId,
        linkedDueId: linkedDueId,
        id: id,
        receiptUrl: receiptUrl,
        note: note,
        amount: amount,
        createdAt: createdAt,
        updatedAt: updatedAt,
        receivedBy: receivedBy,
        paymentMethod: paymentMethod);
  }
}
