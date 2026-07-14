import 'package:equatable/equatable.dart';

class CustomerDeleteImage extends Equatable {
  final String? customerId;

  final String shopId;

  final String? imgUrl;

  const CustomerDeleteImage(
      {this.customerId, required this.shopId, this.imgUrl});

  @override
  List<Object?> get props => [customerId, shopId, imgUrl];
}
