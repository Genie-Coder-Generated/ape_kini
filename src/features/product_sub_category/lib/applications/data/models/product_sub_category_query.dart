import 'package:equatable/equatable.dart';

class ProductSubCategoryQuery extends Equatable {
  final String? productSubCategoryId;

  final String? shopCategoryId;
  final String? productCategoryId;

  const ProductSubCategoryQuery({
    this.productSubCategoryId,
    this.shopCategoryId,
    this.productCategoryId,
  });

  @override
  List<Object?> get props => [
        productSubCategoryId,
        shopCategoryId,
        productCategoryId,
      ];
}
