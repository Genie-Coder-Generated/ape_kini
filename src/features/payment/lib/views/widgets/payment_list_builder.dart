import 'package:flutter/material.dart';
import 'package:payment/domain/entities/payment_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:payment/views/widgets/payment_list_item.dart';

class PaymentListBuilder extends StatelessWidget {
  const PaymentListBuilder({super.key, required this.payments});

  final List<PaymentEntity> payments;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<PaymentEntity>(
      listData: payments,
      child: (PaymentEntity payment) => PaymentListItem(payment: payment),
    );
  }
}
