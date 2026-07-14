import 'package:flutter/material.dart';
import 'package:refund_transaction/domain/entities/refund_transaction_entity.dart';
import 'package:refund_transaction/views/widgets/refund_transaction_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class RefundTransactionDetailsListBuilder extends StatelessWidget {
  const RefundTransactionDetailsListBuilder(
      {super.key, required this.refundTransactions});

  final List<RefundTransactionEntity> refundTransactions;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<
        RefundTransactionEntity>(
      child: Column(
        children: refundTransactions
            .map((RefundTransactionEntity refundTransaction) =>
                RefundTransactionDetailsListItem(
                    refundTransaction: refundTransaction))
            .toList(),
      ),
    );
  }
}
