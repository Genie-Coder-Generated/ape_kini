import 'package:flutter/material.dart';
import 'package:re_payment/domain/entities/re_payment_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:re_payment/views/widgets/re_payment_list_item.dart';

class RePaymentListBuilder extends StatelessWidget {
  const RePaymentListBuilder({super.key, required this.rePayments});

  final List<RePaymentEntity> rePayments;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<RePaymentEntity>(
      listData: rePayments,
      child: (RePaymentEntity rePayment) =>
          RePaymentListItem(rePayment: rePayment),
    );
  }
}
