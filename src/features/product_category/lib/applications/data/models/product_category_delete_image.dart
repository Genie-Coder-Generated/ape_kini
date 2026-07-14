import 'package:equatable/equatable.dart';

class ProductCategoryDeleteImage extends Equatable {
  final String? productCategoryId;

  final String shopCategoryId;

  final String? imgUrl;

  const ProductCategoryDeleteImage(
      {this.productCategoryId, required this.shopCategoryId, this.imgUrl});

  @override
  List<Object?> get props => [productCategoryId, shopCategoryId, imgUrl];
}
