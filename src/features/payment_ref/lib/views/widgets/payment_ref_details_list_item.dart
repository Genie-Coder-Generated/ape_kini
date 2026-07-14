import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:payment_ref/domain/entities/payment_ref_entity.dart';
import 'package:payment_ref/view_models/payment_ref_selection_cubit/payment_ref_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class PaymentRefDetailsListItem extends StatelessWidget {
  const PaymentRefDetailsListItem({
    super.key,
    required this.paymentRef,
  });

  final PaymentRefEntity paymentRef;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<PaymentRefSelectionCubit>()
          .selectPaymentRef(paymentRefEntity: paymentRef),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      paymentRef.paymentId ?? 'Payment ID',
                      style: AppTextStyles.titleSmall,
                    ),
                    Text(
                      paymentRef.referenceLabel ?? 'Reference Label',
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),
              Text(
                paymentRef.amount?.toFormattedString() ?? '',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
