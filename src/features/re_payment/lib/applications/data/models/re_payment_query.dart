import 'package:equatable/equatable.dart';

class RePaymentQuery extends Equatable {
  final String? rePaymentId;

  final String? shopId;
  final String? customerId;

  const RePaymentQuery({
    this.rePaymentId,
    this.shopId,
    this.customerId,
  });

  @override
  List<Object?> get props => [
        rePaymentId,
        shopId,
        customerId,
      ];
}
