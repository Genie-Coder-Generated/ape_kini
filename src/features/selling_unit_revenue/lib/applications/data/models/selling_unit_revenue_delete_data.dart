import 'package:equatable/equatable.dart';

class SellingUnitRevenueDeleteData extends Equatable {
  final String sellingUnitRevenueId;

  final String shopId;
  final String productId;
  final String? imgUrl;

  const SellingUnitRevenueDeleteData(
      {required this.sellingUnitRevenueId,
      required this.shopId,
      required this.productId,
      this.imgUrl});

  @override
  List<Object?> get props => [sellingUnitRevenueId, shopId, productId, imgUrl];
}
