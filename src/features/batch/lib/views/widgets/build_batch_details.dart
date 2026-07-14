import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:batch/domain/entities/batch_entity.dart';
import 'package:batch/view_models/batch_selection_cubit/batch_selection_cubit.dart';
import 'package:batch/view_models/edit_batch_cubit/edit_batch_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:batch/constants/batch_txt_const.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BuildBatchDetails extends StatelessWidget {
  const BuildBatchDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BatchSelectionCubit, BatchSelectionState>(
      builder: (context, state) {
        if (state is BatchSelected) {
          final BatchEntity batch = state.batchEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Batch PurchaseQuantity Info -------
              Text(batch.purchaseQuantity.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Batch PurchaseCostTotal Info -------
              Text(batch.purchaseCostTotal.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Batch VatAmount Info -------
              Text(batch.vatAmount.toString(), style: AppTextStyles.titleLarge),

              // ----- Batch TransportCost Info -------
              Text(batch.transportCost.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Batch HandlingCost Info -------
              Text(batch.handlingCost.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Batch TotalCost Info -------
              Text(batch.totalCost.toString(), style: AppTextStyles.titleLarge),

              // ----- Batch PurchaseCostPerUnit Info -------
              Text(batch.purchaseCostPerUnit.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Batch BaseUnitCost Info -------
              Text(batch.baseUnitCost.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Batch PurchaseQuantityInBaseUnit Info -------
              Text(batch.purchaseQuantityInBaseUnit.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Batch RemainingQuantityInBaseUnit Info -------
              Text(batch.remainingQuantityInBaseUnit.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Batch ExpiredDate Date Time Picker -------
              // ---- todo! make BatchDatePicker widget
              AppDatePicker(
                cubit: context.read<EditBatchCubit>().expiredDateFieldCubit,
                labelText: 'Select Expired Date',
                placeholderText: 'Tap to pick Expired Date',
                formatter: DateFormat('yyyy-MM-dd'),
              ),

              // ----- Batch LastSoldAt Date Time Picker -------
              // ---- todo! make BatchDatePicker widget
              AppDatePicker(
                cubit: context.read<EditBatchCubit>().lastSoldAtFieldCubit,
                labelText: 'Select Last Sold At',
                placeholderText: 'Tap to pick Last Sold At',
                formatter: DateFormat('yyyy-MM-dd'),
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No batch selected.');
        }
      },
    );
  }
}
