import 'package:equatable/equatable.dart';

class RevenueDeleteData extends Equatable {
  final String revenueId;

  final String shopId;
  final String branchId;
  final String? imgUrl;

  const RevenueDeleteData(
      {required this.revenueId,
      required this.shopId,
      required this.branchId,
      this.imgUrl});

  @override
  List<Object?> get props => [revenueId, shopId, branchId, imgUrl];
}
