import 'package:flutter/material.dart';
import 'package:re_payment/domain/entities/re_payment_entity.dart';
import 'package:re_payment/views/widgets/re_payment_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class RePaymentDetailsListBuilder extends StatelessWidget {
  const RePaymentDetailsListBuilder({super.key, required this.rePayments});

  final List<RePaymentEntity> rePayments;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<RePaymentEntity>(
      child: Column(
        children: rePayments
            .map((RePaymentEntity rePayment) =>
                RePaymentDetailsListItem(rePayment: rePayment))
            .toList(),
      ),
    );
  }
}
