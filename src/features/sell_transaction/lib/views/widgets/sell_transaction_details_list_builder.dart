import 'package:flutter/material.dart';
import 'package:sell_transaction/domain/entities/sell_transaction_entity.dart';
import 'package:sell_transaction/views/widgets/sell_transaction_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class SellTransactionDetailsListBuilder extends StatelessWidget {
  const SellTransactionDetailsListBuilder(
      {super.key, required this.sellTransactions});

  final List<SellTransactionEntity> sellTransactions;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<SellTransactionEntity>(
      child: Column(
        children: sellTransactions
            .map((SellTransactionEntity sellTransaction) =>
                SellTransactionDetailsListItem(
                    sellTransaction: sellTransaction))
            .toList(),
      ),
    );
  }
}
