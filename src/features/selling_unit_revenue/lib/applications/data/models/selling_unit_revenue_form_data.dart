import 'package:equatable/equatable.dart';
import 'package:selling_unit_revenue/domain/entities/selling_unit_revenue_entity.dart';

class SellingUnitRevenueFormData extends Equatable {
  final SellingUnitRevenueEntity sellingUnitRevenueEntity;

  final String shopId;
  final String productId;

  const SellingUnitRevenueFormData({
    required this.sellingUnitRevenueEntity,
    required this.shopId,
    required this.productId,
  });

  @override
  List<Object?> get props => [
        sellingUnitRevenueEntity,
        shopId,
        productId,
      ];
}
