import 'package:flutter/material.dart';
import 'package:refund_transaction/domain/entities/refund_transaction_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:refund_transaction/views/widgets/refund_transaction_list_item.dart';

class RefundTransactionListBuilder extends StatelessWidget {
  const RefundTransactionListBuilder(
      {super.key, required this.refundTransactions});

  final List<RefundTransactionEntity> refundTransactions;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<RefundTransactionEntity>(
      listData: refundTransactions,
      child: (RefundTransactionEntity refundTransaction) =>
          RefundTransactionListItem(refundTransaction: refundTransaction),
    );
  }
}
