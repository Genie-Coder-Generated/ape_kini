import 'package:sell_transaction/domain/entities/sell_transaction_entity.dart';
import 'package:reusable_list_view/extensions/list_filter_extension.dart';

List<SellTransactionEntity> searchSellTransactions({
  required List<SellTransactionEntity> allSellTransactions,
  String? query,
}) {
  query = query?.trim().toLowerCase() ?? '';
  if (query.isEmpty) {
    return allSellTransactions;
  }

  return allSellTransactions.filter([
    (sellTransaction) => sellTransaction.shopId,
    (sellTransaction) => sellTransaction.orderId,
    (sellTransaction) => sellTransaction.productId,
    (sellTransaction) => sellTransaction.variantId,
    (sellTransaction) => sellTransaction.transactionId,
  ], query);
}
