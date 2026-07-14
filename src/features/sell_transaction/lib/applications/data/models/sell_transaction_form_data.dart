import 'package:equatable/equatable.dart';
import 'package:sell_transaction/domain/entities/sell_transaction_entity.dart';

class SellTransactionFormData extends Equatable {
  final SellTransactionEntity sellTransactionEntity;

  final String shopId;
  final String branchId;

  const SellTransactionFormData({
    required this.sellTransactionEntity,
    required this.shopId,
    required this.branchId,
  });

  @override
  List<Object?> get props => [
        sellTransactionEntity,
        shopId,
        branchId,
      ];
}
