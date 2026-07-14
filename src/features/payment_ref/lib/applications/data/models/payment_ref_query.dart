import 'package:equatable/equatable.dart';

class PaymentRefQuery extends Equatable {
  final String? paymentRefId;

  final String? shopId;

  const PaymentRefQuery({
    this.paymentRefId,
    this.shopId,
  });

  @override
  List<Object?> get props => [
        paymentRefId,
        shopId,
      ];
}
