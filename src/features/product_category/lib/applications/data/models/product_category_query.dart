import 'package:equatable/equatable.dart';

class ProductCategoryQuery extends Equatable {
  final String? productCategoryId;

  final String? shopCategoryId;

  const ProductCategoryQuery({
    this.productCategoryId,
    this.shopCategoryId,
  });

  @override
  List<Object?> get props => [
        productCategoryId,
        shopCategoryId,
      ];
}
