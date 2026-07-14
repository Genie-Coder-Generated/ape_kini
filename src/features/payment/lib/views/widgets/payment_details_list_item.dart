import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:payment/domain/entities/payment_entity.dart';
import 'package:payment/view_models/payment_selection_cubit/payment_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class PaymentDetailsListItem extends StatelessWidget {
  const PaymentDetailsListItem({
    super.key,
    required this.payment,
  });

  final PaymentEntity payment;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<PaymentSelectionCubit>()
          .selectPayment(paymentEntity: payment),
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
                      payment.amount?.toFormattedString() ?? '',
                      style: AppTextStyles.titleSmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
