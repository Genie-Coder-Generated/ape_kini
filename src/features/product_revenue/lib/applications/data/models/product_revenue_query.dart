import 'package:equatable/equatable.dart';

class ProductRevenueQuery extends Equatable {
  final String? productRevenueId;

  final String? shopId;
  final String? productId;

  const ProductRevenueQuery({
    this.productRevenueId,
    this.shopId,
    this.productId,
  });

  @override
  List<Object?> get props => [
        productRevenueId,
        shopId,
        productId,
      ];
}
