import 'package:payment_transaction/data/models/payment_transaction_model.dart';
import 'package:payment_transaction/domain/entities/payment_transaction_entity.dart';

extension PaymentTransactionModelToEntity on PaymentTransactionModel {
  PaymentTransactionEntity toEntity() {
    return PaymentTransactionEntity(
        paymentId: paymentId,
        id: id,
        gatewayPaymentId: gatewayPaymentId,
        senderNumber: senderNumber,
        amount: amount,
        gatewayFeeAmount: gatewayFeeAmount,
        netReceivedAmount: netReceivedAmount,
        attemptCount: attemptCount,
        verifiedAt: verifiedAt,
        completedAt: completedAt,
        createdAt: createdAt,
        verifiedBy: verifiedBy,
        paymentMethod: paymentMethod,
        gateway: gateway,
        transactionStatus: transactionStatus,
        verificationStatus: verificationStatus,
        failureReason: failureReason,
        rawResponse: rawResponse);
  }
}

extension PaymentTransactionEntityToModel on PaymentTransactionEntity {
  PaymentTransactionModel toModel() {
    return PaymentTransactionModel(
        paymentId: paymentId,
        id: id,
        gatewayPaymentId: gatewayPaymentId,
        senderNumber: senderNumber,
        amount: amount,
        gatewayFeeAmount: gatewayFeeAmount,
        netReceivedAmount: netReceivedAmount,
        attemptCount: attemptCount,
        verifiedAt: verifiedAt,
        completedAt: completedAt,
        createdAt: createdAt,
        verifiedBy: verifiedBy,
        paymentMethod: paymentMethod,
        gateway: gateway,
        transactionStatus: transactionStatus,
        verificationStatus: verificationStatus,
        failureReason: failureReason,
        rawResponse: rawResponse);
  }
}
