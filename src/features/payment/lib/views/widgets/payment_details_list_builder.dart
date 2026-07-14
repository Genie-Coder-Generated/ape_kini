import 'package:flutter/material.dart';
import 'package:payment/domain/entities/payment_entity.dart';
import 'package:payment/views/widgets/payment_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class PaymentDetailsListBuilder extends StatelessWidget {
  const PaymentDetailsListBuilder({super.key, required this.payments});

  final List<PaymentEntity> payments;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<PaymentEntity>(
      child: Column(
        children: payments
            .map((PaymentEntity payment) =>
                PaymentDetailsListItem(payment: payment))
            .toList(),
      ),
    );
  }
}
