import 'package:equatable/equatable.dart';

class ProductCategoryDeleteData extends Equatable {
  final String productCategoryId;

  final String shopCategoryId;
  final String? imgUrl;

  const ProductCategoryDeleteData(
      {required this.productCategoryId,
      required this.shopCategoryId,
      this.imgUrl});

  @override
  List<Object?> get props => [productCategoryId, shopCategoryId, imgUrl];
}
