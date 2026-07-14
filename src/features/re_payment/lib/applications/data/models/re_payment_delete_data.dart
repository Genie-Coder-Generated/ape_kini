import 'package:equatable/equatable.dart';

class RePaymentDeleteData extends Equatable {
  final String rePaymentId;

  final String shopId;
  final String customerId;
  final String? imgUrl;

  const RePaymentDeleteData(
      {required this.rePaymentId,
      required this.shopId,
      required this.customerId,
      this.imgUrl});

  @override
  List<Object?> get props => [rePaymentId, shopId, customerId, imgUrl];
}
