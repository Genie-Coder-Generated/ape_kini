import 'package:flutter/material.dart';
import 'package:payment_ref/domain/entities/payment_ref_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:payment_ref/views/widgets/payment_ref_list_item.dart';

class PaymentRefListBuilder extends StatelessWidget {
  const PaymentRefListBuilder({super.key, required this.paymentRefs});

  final List<PaymentRefEntity> paymentRefs;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<PaymentRefEntity>(
      listData: paymentRefs,
      child: (PaymentRefEntity paymentRef) =>
          PaymentRefListItem(paymentRef: paymentRef),
    );
  }
}
