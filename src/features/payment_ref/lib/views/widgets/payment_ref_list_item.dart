import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:payment_ref/domain/entities/payment_ref_entity.dart';
import 'package:payment_ref/view_models/payment_ref_selection_cubit/payment_ref_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class PaymentRefListItem extends StatelessWidget {
  const PaymentRefListItem({
    super.key,
    required this.paymentRef,
  });

  final PaymentRefEntity paymentRef;

  @override
  Widget build(BuildContext context) {
    // ToDo! Add Your Required List Item Design
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: ListTile(
          onTap: () => context
              .read<PaymentRefSelectionCubit>()
              .selectPaymentRef(paymentRefEntity: paymentRef),
          contentPadding: const EdgeInsets.all(16.0),
          title: Text(
            paymentRef.paymentId ?? 'Payment ID',
            style: AppTextStyles.titleSmall,
          ),
          subtitle: Text(
            paymentRef.referenceLabel ?? 'Reference Label',
            style: AppTextStyles.subtitle,
          ),
          trailing: Text(
            paymentRef.amount?.toFormattedString() ?? '',
            style: AppTextStyles.caption,
          ),
        ),
      ),
    );
  }
}
