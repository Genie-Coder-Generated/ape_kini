import 'package:equatable/equatable.dart';

class ProductCategoryListQuery extends Equatable {
  final String? shopCategoryId;

  const ProductCategoryListQuery({
    this.shopCategoryId,
  });

  @override
  List<Object?> get props => [
        shopCategoryId,
      ];
}
