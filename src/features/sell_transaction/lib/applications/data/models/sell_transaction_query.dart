import 'package:equatable/equatable.dart';

class SellTransactionQuery extends Equatable {
  final String? sellTransactionId;

  final String? shopId;
  final String? branchId;

  const SellTransactionQuery({
    this.sellTransactionId,
    this.shopId,
    this.branchId,
  });

  @override
  List<Object?> get props => [
        sellTransactionId,
        shopId,
        branchId,
      ];
}
