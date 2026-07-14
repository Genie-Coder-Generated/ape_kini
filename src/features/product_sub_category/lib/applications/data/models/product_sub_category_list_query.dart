import 'package:equatable/equatable.dart';

class ProductSubCategoryListQuery extends Equatable {
  final String? shopCategoryId;
  final String? productCategoryId;

  const ProductSubCategoryListQuery({
    this.shopCategoryId,
    this.productCategoryId,
  });

  @override
  List<Object?> get props => [
        shopCategoryId,
        productCategoryId,
      ];
}
