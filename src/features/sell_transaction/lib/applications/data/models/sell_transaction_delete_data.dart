import 'package:equatable/equatable.dart';

class SellTransactionDeleteData extends Equatable {
  final String sellTransactionId;

  final String shopId;
  final String branchId;
  final String? imgUrl;

  const SellTransactionDeleteData(
      {required this.sellTransactionId,
      required this.shopId,
      required this.branchId,
      this.imgUrl});

  @override
  List<Object?> get props => [sellTransactionId, shopId, branchId, imgUrl];
}
