import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:re_payment/domain/entities/re_payment_entity.dart';
import 'package:re_payment/view_models/re_payment_selection_cubit/re_payment_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class RePaymentDetailsListItem extends StatelessWidget {
  const RePaymentDetailsListItem({super.key, required this.rePayment});

  final RePaymentEntity rePayment;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0.2,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListTile(
          onTap: () => context
              .read<RePaymentSelectionCubit>()
              .selectRePayment(rePaymentEntity: rePayment),
          leading: AppCircleAvatar(imageSource: rePayment.receiptUrl),
          title: Text(
            rePayment.amount?.toFormattedString() ?? '',
            style: AppTextStyles.titleSmall,
          ),
          subtitle: Text(
            rePayment.note ?? 'Note',
            style: AppTextStyles.subtitle,
          ),
          trailing: Text(
            rePayment.updatedAt?.toTimeAgo ?? '',
            style: AppTextStyles.caption,
          ),
        ),
      ),
    );
  }
}
