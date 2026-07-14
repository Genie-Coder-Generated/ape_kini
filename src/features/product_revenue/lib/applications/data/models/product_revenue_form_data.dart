import 'package:equatable/equatable.dart';
import 'package:product_revenue/domain/entities/product_revenue_entity.dart';

class ProductRevenueFormData extends Equatable {
  final ProductRevenueEntity productRevenueEntity;

  final String shopId;
  final String productId;

  const ProductRevenueFormData({
    required this.productRevenueEntity,
    required this.shopId,
    required this.productId,
  });

  @override
  List<Object?> get props => [
        productRevenueEntity,
        shopId,
        productId,
      ];
}
