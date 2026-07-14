import 'package:equatable/equatable.dart';

class PaymentQuery extends Equatable {
  final String? paymentId;

  const PaymentQuery({
    this.paymentId,
  });

  @override
  List<Object?> get props => [
        paymentId,
      ];
}
