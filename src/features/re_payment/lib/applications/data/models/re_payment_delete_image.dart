import 'package:equatable/equatable.dart';

class RePaymentDeleteImage extends Equatable {
  final String? rePaymentId;

  final String shopId;
  final String customerId;

  final String? imgUrl;

  const RePaymentDeleteImage(
      {this.rePaymentId,
      required this.shopId,
      required this.customerId,
      this.imgUrl});

  @override
  List<Object?> get props => [rePaymentId, shopId, customerId, imgUrl];
}
