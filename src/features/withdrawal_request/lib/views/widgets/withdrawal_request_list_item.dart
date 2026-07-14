import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:withdrawal_request/domain/entities/withdrawal_request_entity.dart';
import 'package:withdrawal_request/view_models/withdrawal_request_selection_cubit/withdrawal_request_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class WithdrawalRequestListItem extends StatelessWidget {
  const WithdrawalRequestListItem({
    super.key,
    required this.withdrawalRequest,
  });

  final WithdrawalRequestEntity withdrawalRequest;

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
              .read<WithdrawalRequestSelectionCubit>()
              .selectWithdrawalRequest(
                  withdrawalRequestEntity: withdrawalRequest),
          contentPadding: const EdgeInsets.all(16.0),
          title: Text(
            withdrawalRequest.amount?.toFormattedString() ?? '',
            style: AppTextStyles.titleSmall,
          ),
          subtitle: Text(
            withdrawalRequest.paymentMethod?.name ?? 'Payment Method',
            style: AppTextStyles.subtitle,
          ),
        ),
      ),
    );
  }
}
