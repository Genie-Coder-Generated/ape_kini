import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:refund_transaction/domain/entities/refund_transaction_entity.dart';
import 'package:refund_transaction/view_models/refund_transaction_selection_cubit/refund_transaction_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class RefundTransactionDetailsListItem extends StatelessWidget {
  const RefundTransactionDetailsListItem({
    super.key,
    required this.refundTransaction,
  });

  final RefundTransactionEntity refundTransaction;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<RefundTransactionSelectionCubit>()
          .selectRefundTransaction(refundTransactionEntity: refundTransaction),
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
                      refundTransaction.refundAmount?.toFormattedString() ?? '',
                      style: AppTextStyles.titleSmall,
                    ),
                    Text(
                      refundTransaction.refundReason?.name ?? 'Refund Reason',
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),
              Text(
                refundTransaction.refundedAt?.toTimeAgo ?? '',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
