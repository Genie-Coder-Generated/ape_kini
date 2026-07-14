import 'package:flutter/material.dart';
import 'package:batch_loss/constants/batch_loss_txt_const.dart';
import 'batch_loss_text_field.dart';
import 'batch_loss_form_submit_button.dart';
import 'package:batch_loss/domain/entities/batch_loss_entity.dart';
import 'package:batch_loss/view_models/edit_batch_loss_cubit/edit_batch_loss_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:batch_loss/views/widgets/batch_loss_image_picker.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BatchLossEditForm extends StatelessWidget {
  const BatchLossEditForm({super.key, this.batchLoss});

  final BatchLossEntity? batchLoss;

  @override
  Widget build(BuildContext context) {
    final editBatchLossCubit = context.read<EditBatchLossCubit>();
    final formKey = editBatchLossCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditBatchLossCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editBatchLossCubit.state.isUpdate || batchLoss?.id != null
                  ? BatchLossTxtConst.updateBatchLoss
                  : BatchLossTxtConst.newBatchLoss,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- BatchLoss Supplier Img Url Picker -------
            BatchLossImagePicker(
              imgUrl: batchLoss?.supplierImgUrl,
              onChanged: context
                  .read<EditBatchLossCubit>()
                  .supplierImgUrlFieldCubit
                  .selectImage,
            ),

            // ----- BatchLoss Supplier Phone input Field -------
            BatchLossTextField(
              labelText: BatchLossTxtConst.batchLossSupplierPhone,
              hintText: BatchLossTxtConst.enterBatchLossSupplierPhone,
              fieldCubit: editBatchLossCubit.supplierPhoneFieldCubit,
              keyboardType: TextInputType.phone,
            ),

            // ----- BatchLoss Quantity In Base Unit input Field -------
            BatchLossTextField(
              labelText: BatchLossTxtConst.batchLossQuantityInBaseUnit,
              hintText: BatchLossTxtConst.enterBatchLossQuantityInBaseUnit,
              fieldCubit: editBatchLossCubit.quantityInBaseUnitFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- BatchLoss Purchase Cost input Field -------
            BatchLossTextField(
              labelText: BatchLossTxtConst.batchLossPurchaseCost,
              hintText: BatchLossTxtConst.enterBatchLossPurchaseCost,
              fieldCubit: editBatchLossCubit.purchaseCostFieldCubit,
            ),

            // ----- BatchLoss Refund Amount input Field -------
            BatchLossTextField(
              labelText: BatchLossTxtConst.batchLossRefundAmount,
              hintText: BatchLossTxtConst.enterBatchLossRefundAmount,
              fieldCubit: editBatchLossCubit.refundAmountFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- BatchLoss Loss Amount input Field -------
            BatchLossTextField(
              labelText: BatchLossTxtConst.batchLossLossAmount,
              hintText: BatchLossTxtConst.enterBatchLossLossAmount,
              fieldCubit: editBatchLossCubit.lossAmountFieldCubit,
            ),

            // ----- BatchLoss Is Returnable Switch Button -------
            AppSwitchCard(
              title: BatchLossTxtConst.setBatchLossIsReturnable,
              activeTxt: BatchLossTxtConst.batchLossIsReturnable,
              disableTxt: BatchLossTxtConst.batchLossNotIsReturnable,
              onChanged: (bool value) => context
                  .read<EditBatchLossCubit>()
                  .isReturnableSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditBatchLossCubit>()
                  .isReturnableSwitchCubit
                  .state
                  .value,
            ),

            // ----- BatchLoss Expired At Date Time Picker -------
            AppDatePicker(
              cubit: context.read<EditBatchLossCubit>().expiredAtFieldCubit,
              labelText: 'Select Expired At',
              placeholderText: 'Tap to pick Expired At',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            // ----- BatchLoss Note input Field -------
            BatchLossTextField(
              labelText: BatchLossTxtConst.batchLossNote,
              hintText: BatchLossTxtConst.enterBatchLossNote,
              fieldCubit: editBatchLossCubit.noteFieldCubit,
            ),

            // ----- BatchLoss Supplier Name input Field -------
            BatchLossTextField(
              labelText: BatchLossTxtConst.batchLossSupplierName,
              hintText: BatchLossTxtConst.enterBatchLossSupplierName,
              fieldCubit: editBatchLossCubit.supplierNameFieldCubit,
              keyboardType: TextInputType.name,
            ),

            const SizedBox(height: 8),

            BatchLossFormSubmitButton(batchLossId: batchLoss?.id),
          ],
        ),
      ),
    );
  }
}
