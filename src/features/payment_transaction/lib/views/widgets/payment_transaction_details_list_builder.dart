import 'package:flutter/material.dart';
import 'package:payment_transaction/domain/entities/payment_transaction_entity.dart';
import 'package:payment_transaction/views/widgets/payment_transaction_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class PaymentTransactionDetailsListBuilder extends StatelessWidget {
  const PaymentTransactionDetailsListBuilder(
      {super.key, required this.paymentTransactions});

  final List<PaymentTransactionEntity> paymentTransactions;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<
        PaymentTransactionEntity>(
      child: Column(
        children: paymentTransactions
            .map((PaymentTransactionEntity paymentTransaction) =>
                PaymentTransactionDetailsListItem(
                    paymentTransaction: paymentTransaction))
            .toList(),
      ),
    );
  }
}
