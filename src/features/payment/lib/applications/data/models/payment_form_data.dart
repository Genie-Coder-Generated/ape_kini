import 'package:equatable/equatable.dart';
import 'package:payment/domain/entities/payment_entity.dart';

class PaymentFormData extends Equatable {
  final PaymentEntity paymentEntity;

  const PaymentFormData({
    required this.paymentEntity,
  });

  @override
  List<Object?> get props => [
        paymentEntity,
      ];
}
