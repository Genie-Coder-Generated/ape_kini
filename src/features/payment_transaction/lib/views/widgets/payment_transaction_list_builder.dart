import 'package:flutter/material.dart';
import 'package:payment_transaction/domain/entities/payment_transaction_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:payment_transaction/views/widgets/payment_transaction_list_item.dart';

class PaymentTransactionListBuilder extends StatelessWidget {
  const PaymentTransactionListBuilder(
      {super.key, required this.paymentTransactions});

  final List<PaymentTransactionEntity> paymentTransactions;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<PaymentTransactionEntity>(
      listData: paymentTransactions,
      child: (PaymentTransactionEntity paymentTransaction) =>
          PaymentTransactionListItem(paymentTransaction: paymentTransaction),
    );
  }
}
