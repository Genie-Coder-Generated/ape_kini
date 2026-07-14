import 'package:equatable/equatable.dart';

class ProductRevenueListQuery extends Equatable {
  final String? shopId;
  final String? productId;

  const ProductRevenueListQuery({
    this.shopId,
    this.productId,
  });

  @override
  List<Object?> get props => [
        shopId,
        productId,
      ];
}
