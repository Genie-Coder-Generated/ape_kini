import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:re_payment/domain/entities/re_payment_entity.dart';
import 'package:re_payment/view_models/re_payment_selection_cubit/re_payment_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class RePaymentListItem extends StatelessWidget {
  const RePaymentListItem({
    super.key,
    required this.rePayment,
  });

  final RePaymentEntity rePayment;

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
              .read<RePaymentSelectionCubit>()
              .selectRePayment(rePaymentEntity: rePayment),
          contentPadding: const EdgeInsets.all(16.0),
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
