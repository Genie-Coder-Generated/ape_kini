import 'package:equatable/equatable.dart';

class PaymentDeleteData extends Equatable {
  final String paymentId;

  final String? imgUrl;

  const PaymentDeleteData({required this.paymentId, this.imgUrl});

  @override
  List<Object?> get props => [paymentId, imgUrl];
}
