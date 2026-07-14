import 'package:equatable/equatable.dart';

class PaymentTransactionDeleteData extends Equatable {
  final String paymentTransactionId;

  final String paymentId;
  final String? imgUrl;

  const PaymentTransactionDeleteData(
      {required this.paymentTransactionId,
      required this.paymentId,
      this.imgUrl});

  @override
  List<Object?> get props => [paymentTransactionId, paymentId, imgUrl];
}
