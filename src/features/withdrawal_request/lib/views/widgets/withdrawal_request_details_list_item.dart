import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:withdrawal_request/domain/entities/withdrawal_request_entity.dart';
import 'package:withdrawal_request/view_models/withdrawal_request_selection_cubit/withdrawal_request_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class WithdrawalRequestDetailsListItem extends StatelessWidget {
  const WithdrawalRequestDetailsListItem({
    super.key,
    required this.withdrawalRequest,
  });

  final WithdrawalRequestEntity withdrawalRequest;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<WithdrawalRequestSelectionCubit>()
          .selectWithdrawalRequest(withdrawalRequestEntity: withdrawalRequest),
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
                      withdrawalRequest.amount?.toFormattedString() ?? '',
                      style: AppTextStyles.titleSmall,
                    ),
                    Text(
                      withdrawalRequest.paymentMethod?.name ?? 'Payment Method',
                      style: AppTextStyles.subtitle,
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
