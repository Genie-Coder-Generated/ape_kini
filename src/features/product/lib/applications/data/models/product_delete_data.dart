import 'package:equatable/equatable.dart';

class ProductDeleteData extends Equatable {
  final String productId;

  final String shopId;
  final String? imgUrl;

  const ProductDeleteData(
      {required this.productId, required this.shopId, this.imgUrl});

  @override
  List<Object?> get props => [productId, shopId, imgUrl];
}
