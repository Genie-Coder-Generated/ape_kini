import 'package:equatable/equatable.dart';

class PaymentTransactionQuery extends Equatable {
  final String? paymentTransactionId;

  final String? paymentId;

  const PaymentTransactionQuery({
    this.paymentTransactionId,
    this.paymentId,
  });

  @override
  List<Object?> get props => [
        paymentTransactionId,
        paymentId,
      ];
}
