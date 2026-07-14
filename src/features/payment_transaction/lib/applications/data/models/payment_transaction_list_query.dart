import 'package:equatable/equatable.dart';

class PaymentTransactionListQuery extends Equatable {
  final String? paymentId;

  const PaymentTransactionListQuery({
    this.paymentId,
  });

  @override
  List<Object?> get props => [
        paymentId,
      ];
}
