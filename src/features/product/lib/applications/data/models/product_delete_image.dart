import 'package:equatable/equatable.dart';

class ProductDeleteImage extends Equatable {
  final String? productId;

  final String shopId;

  final String? imgUrl;

  const ProductDeleteImage({this.productId, required this.shopId, this.imgUrl});

  @override
  List<Object?> get props => [productId, shopId, imgUrl];
}
