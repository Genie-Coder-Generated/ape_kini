import 'package:flutter/material.dart';
import 'package:sell_transaction/domain/entities/sell_transaction_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:sell_transaction/views/widgets/sell_transaction_list_item.dart';

class SellTransactionListBuilder extends StatelessWidget {
  const SellTransactionListBuilder({super.key, required this.sellTransactions});

  final List<SellTransactionEntity> sellTransactions;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<SellTransactionEntity>(
      listData: sellTransactions,
      child: (SellTransactionEntity sellTransaction) =>
          SellTransactionListItem(sellTransaction: sellTransaction),
    );
  }
}
