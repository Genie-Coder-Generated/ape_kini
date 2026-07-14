import 'package:equatable/equatable.dart';

class SellingUnitRevenueQuery extends Equatable {
  final String? sellingUnitRevenueId;

  final String? shopId;
  final String? productId;

  const SellingUnitRevenueQuery({
    this.sellingUnitRevenueId,
    this.shopId,
    this.productId,
  });

  @override
  List<Object?> get props => [
        sellingUnitRevenueId,
        shopId,
        productId,
      ];
}
