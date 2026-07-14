import 'package:equatable/equatable.dart';

class SellingUnitRevenueListQuery extends Equatable {
  final String? shopId;
  final String? productId;

  const SellingUnitRevenueListQuery({
    this.shopId,
    this.productId,
  });

  @override
  List<Object?> get props => [
        shopId,
        productId,
      ];
}
