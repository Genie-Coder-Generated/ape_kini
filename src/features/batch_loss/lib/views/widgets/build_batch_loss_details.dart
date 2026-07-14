import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:batch_loss/domain/entities/batch_loss_entity.dart';
import 'package:batch_loss/view_models/batch_loss_selection_cubit/batch_loss_selection_cubit.dart';
import 'package:batch_loss/view_models/edit_batch_loss_cubit/edit_batch_loss_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:batch_loss/constants/batch_loss_txt_const.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'batch_loss_image_picker.dart';

class BuildBatchLossDetails extends StatelessWidget {
  const BuildBatchLossDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BatchLossSelectionCubit, BatchLossSelectionState>(
      builder: (context, state) {
        if (state is BatchLossSelected) {
          final BatchLossEntity batchLoss = state.batchLossEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- BatchLoss SupplierImgUrl -------
              if (batchLoss.supplierImgUrl == null)
                BatchLossImagePicker(imgUrl: batchLoss.supplierImgUrl),
              if (batchLoss.supplierImgUrl != null)
                AppCircleAvatar(
                    imageSource: batchLoss.supplierImgUrl, radius: 100),

              // ----- BatchLoss QuantityInBaseUnit Info -------
              Text(batchLoss.quantityInBaseUnit.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- BatchLoss PurchaseCost Info -------
              Text(batchLoss.purchaseCost.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- BatchLoss RefundAmount Info -------
              Text(batchLoss.refundAmount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- BatchLoss LossAmount Info -------
              Text(batchLoss.lossAmount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- BatchLoss IsReturnable Switch Button -------
              AppSwitchCard(
                title: BatchLossTxtConst.setBatchLossIsReturnable,
                activeTxt: BatchLossTxtConst.batchLossIsReturnable,
                disableTxt: BatchLossTxtConst.batchLossNotIsReturnable,
                onChanged: (bool isReturnable) => context
                    .read<EditBatchLossCubit>()
                    .isReturnableSwitchCubit
                    .onChanged(isReturnable),
                initSwitched: context
                    .read<EditBatchLossCubit>()
                    .isReturnableSwitchCubit
                    .state
                    .value,
              ),

              // ----- BatchLoss ExpiredAt Date Time Picker -------
              // ---- todo! make BatchLossDatePicker widget
              AppDatePicker(
                cubit: context.read<EditBatchLossCubit>().expiredAtFieldCubit,
                labelText: 'Select Expired At',
                placeholderText: 'Tap to pick Expired At',
                formatter: DateFormat('yyyy-MM-dd'),
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No batchLoss selected.');
        }
      },
    );
  }
}
