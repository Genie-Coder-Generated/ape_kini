import 'package:equatable/equatable.dart';
import 'package:payment_transaction/domain/entities/payment_transaction_entity.dart';

class PaymentTransactionFormData extends Equatable {
  final PaymentTransactionEntity paymentTransactionEntity;

  final String paymentId;

  const PaymentTransactionFormData({
    required this.paymentTransactionEntity,
    required this.paymentId,
  });

  @override
  List<Object?> get props => [
        paymentTransactionEntity,
        paymentId,
      ];
}
