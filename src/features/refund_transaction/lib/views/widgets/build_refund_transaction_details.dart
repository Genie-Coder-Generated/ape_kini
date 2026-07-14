import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:refund_transaction/domain/entities/refund_transaction_entity.dart';
import 'package:refund_transaction/view_models/refund_transaction_selection_cubit/refund_transaction_selection_cubit.dart';
import 'package:refund_transaction/view_models/edit_refund_transaction_cubit/edit_refund_transaction_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:refund_transaction/constants/refund_transaction_txt_const.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BuildRefundTransactionDetails extends StatelessWidget {
  const BuildRefundTransactionDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RefundTransactionSelectionCubit,
        RefundTransactionSelectionState>(
      builder: (context, state) {
        if (state is RefundTransactionSelected) {
          final RefundTransactionEntity refundTransaction =
              state.refundTransactionEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- RefundTransaction QuantityRefundedInSellingUnit Info -------
              Text(refundTransaction.quantityRefundedInSellingUnit.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- RefundTransaction QuantityRefundedInBaseUnit Info -------
              Text(refundTransaction.quantityRefundedInBaseUnit.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- RefundTransaction RefundSubtotal Info -------
              Text(refundTransaction.refundSubtotal.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- RefundTransaction RefundDiscount Info -------
              Text(refundTransaction.refundDiscount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- RefundTransaction RefundVat Info -------
              Text(refundTransaction.refundVat.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- RefundTransaction RefundAmount Info -------
              Text(refundTransaction.refundAmount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- RefundTransaction ProfitReversed Info -------
              Text(refundTransaction.profitReversed.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- RefundTransaction IsRestocked Switch Button -------
              AppSwitchCard(
                title:
                    RefundTransactionTxtConst.setRefundTransactionIsRestocked,
                activeTxt:
                    RefundTransactionTxtConst.refundTransactionIsRestocked,
                disableTxt:
                    RefundTransactionTxtConst.refundTransactionNotIsRestocked,
                onChanged: (bool isRestocked) => context
                    .read<EditRefundTransactionCubit>()
                    .isRestockedSwitchCubit
                    .onChanged(isRestocked),
                initSwitched: context
                    .read<EditRefundTransactionCubit>()
                    .isRestockedSwitchCubit
                    .state
                    .value,
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(
              title: 'No refundTransaction selected.');
        }
      },
    );
  }
}
