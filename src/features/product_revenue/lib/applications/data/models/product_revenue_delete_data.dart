import 'package:equatable/equatable.dart';

class ProductRevenueDeleteData extends Equatable {
  final String productRevenueId;

  final String shopId;
  final String productId;
  final String? imgUrl;

  const ProductRevenueDeleteData(
      {required this.productRevenueId,
      required this.shopId,
      required this.productId,
      this.imgUrl});

  @override
  List<Object?> get props => [productRevenueId, shopId, productId, imgUrl];
}
