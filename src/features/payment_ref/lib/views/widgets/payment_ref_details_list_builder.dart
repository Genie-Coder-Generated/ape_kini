import 'package:flutter/material.dart';
import 'package:payment_ref/domain/entities/payment_ref_entity.dart';
import 'package:payment_ref/views/widgets/payment_ref_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class PaymentRefDetailsListBuilder extends StatelessWidget {
  const PaymentRefDetailsListBuilder({super.key, required this.paymentRefs});

  final List<PaymentRefEntity> paymentRefs;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<PaymentRefEntity>(
      child: Column(
        children: paymentRefs
            .map((PaymentRefEntity paymentRef) =>
                PaymentRefDetailsListItem(paymentRef: paymentRef))
            .toList(),
      ),
    );
  }
}
