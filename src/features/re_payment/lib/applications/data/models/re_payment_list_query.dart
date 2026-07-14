import 'package:equatable/equatable.dart';

class RePaymentListQuery extends Equatable {
  final String? shopId;
  final String? customerId;

  const RePaymentListQuery({
    this.shopId,
    this.customerId,
  });

  @override
  List<Object?> get props => [
        shopId,
        customerId,
      ];
}
