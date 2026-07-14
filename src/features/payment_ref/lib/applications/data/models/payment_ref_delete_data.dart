import 'package:equatable/equatable.dart';

class PaymentRefDeleteData extends Equatable {
  final String paymentRefId;

  final String shopId;
  final String? imgUrl;

  const PaymentRefDeleteData(
      {required this.paymentRefId, required this.shopId, this.imgUrl});

  @override
  List<Object?> get props => [paymentRefId, shopId, imgUrl];
}
