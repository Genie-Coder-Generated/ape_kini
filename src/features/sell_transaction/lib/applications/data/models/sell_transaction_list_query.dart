import 'package:equatable/equatable.dart';

class SellTransactionListQuery extends Equatable {
  final String? shopId;
  final String? branchId;

  const SellTransactionListQuery({
    this.shopId,
    this.branchId,
  });

  @override
  List<Object?> get props => [
        shopId,
        branchId,
      ];
}
