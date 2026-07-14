import 'package:equatable/equatable.dart';
import 'package:payment_ref/domain/entities/payment_ref_entity.dart';

class PaymentRefFormData extends Equatable {
  final PaymentRefEntity paymentRefEntity;

  final String shopId;

  const PaymentRefFormData({
    required this.paymentRefEntity,
    required this.shopId,
  });

  @override
  List<Object?> get props => [
        paymentRefEntity,
        shopId,
      ];
}
