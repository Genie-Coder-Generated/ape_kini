import 'package:equatable/equatable.dart';

class ProductSubCategoryDeleteImage extends Equatable {
  final String? productSubCategoryId;

  final String shopCategoryId;
  final String productCategoryId;

  final String? imgUrl;

  const ProductSubCategoryDeleteImage(
      {this.productSubCategoryId,
      required this.shopCategoryId,
      required this.productCategoryId,
      this.imgUrl});

  @override
  List<Object?> get props =>
      [productSubCategoryId, shopCategoryId, productCategoryId, imgUrl];
}
