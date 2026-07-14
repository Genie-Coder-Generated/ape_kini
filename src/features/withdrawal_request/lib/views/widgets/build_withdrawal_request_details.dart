import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:withdrawal_request/domain/entities/withdrawal_request_entity.dart';
import 'package:withdrawal_request/view_models/withdrawal_request_selection_cubit/withdrawal_request_selection_cubit.dart';
import 'package:withdrawal_request/view_models/edit_withdrawal_request_cubit/edit_withdrawal_request_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:withdrawal_request/constants/withdrawal_request_txt_const.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BuildWithdrawalRequestDetails extends StatelessWidget {
  const BuildWithdrawalRequestDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WithdrawalRequestSelectionCubit,
        WithdrawalRequestSelectionState>(
      builder: (context, state) {
        if (state is WithdrawalRequestSelected) {
          final WithdrawalRequestEntity withdrawalRequest =
              state.withdrawalRequestEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- WithdrawalRequest AccountNumber Info -------
              Text(
                  withdrawalRequest.accountNumber ??
                      'No accountNumber Available',
                  style: AppTextStyles.titleLarge),

              // ----- WithdrawalRequest Amount Info -------
              Text(withdrawalRequest.amount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- WithdrawalRequest ProcessedAt Date Time Picker -------
              // ---- todo! make WithdrawalRequestDatePicker widget
              AppDatePicker(
                cubit: context
                    .read<EditWithdrawalRequestCubit>()
                    .processedAtFieldCubit,
                labelText: 'Select Processed At',
                placeholderText: 'Tap to pick Processed At',
                formatter: DateFormat('yyyy-MM-dd'),
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(
              title: 'No withdrawalRequest selected.');
        }
      },
    );
  }
}
