import 'package:flutter/material.dart';
import 'package:batch/constants/batch_txt_const.dart';
import 'batch_text_field.dart';
import 'batch_form_submit_button.dart';
import 'package:batch/domain/entities/batch_entity.dart';
import 'package:batch/view_models/edit_batch_cubit/edit_batch_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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

class BatchEditForm extends StatelessWidget {
  const BatchEditForm({super.key, this.batch});

  final BatchEntity? batch;

  @override
  Widget build(BuildContext context) {
    final editBatchCubit = context.read<EditBatchCubit>();
    final formKey = editBatchCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditBatchCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editBatchCubit.state.isUpdate || batch?.batchId != null
                  ? BatchTxtConst.updateBatch
                  : BatchTxtConst.newBatch,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Batch Purchase Quantity input Field -------
            BatchTextField(
              labelText: BatchTxtConst.batchPurchaseQuantity,
              hintText: BatchTxtConst.enterBatchPurchaseQuantity,
              fieldCubit: editBatchCubit.purchaseQuantityFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Batch Purchase Cost Total input Field -------
            BatchTextField(
              labelText: BatchTxtConst.batchPurchaseCostTotal,
              hintText: BatchTxtConst.enterBatchPurchaseCostTotal,
              fieldCubit: editBatchCubit.purchaseCostTotalFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Batch Vat Amount input Field -------
            BatchTextField(
              labelText: BatchTxtConst.batchVatAmount,
              hintText: BatchTxtConst.enterBatchVatAmount,
              fieldCubit: editBatchCubit.vatAmountFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Batch Transport Cost input Field -------
            BatchTextField(
              labelText: BatchTxtConst.batchTransportCost,
              hintText: BatchTxtConst.enterBatchTransportCost,
              fieldCubit: editBatchCubit.transportCostFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Batch Handling Cost input Field -------
            BatchTextField(
              labelText: BatchTxtConst.batchHandlingCost,
              hintText: BatchTxtConst.enterBatchHandlingCost,
              fieldCubit: editBatchCubit.handlingCostFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Batch Total Cost input Field -------
            BatchTextField(
              labelText: BatchTxtConst.batchTotalCost,
              hintText: BatchTxtConst.enterBatchTotalCost,
              fieldCubit: editBatchCubit.totalCostFieldCubit,
            ),

            // ----- Batch Purchase Cost Per Unit input Field -------
            BatchTextField(
              labelText: BatchTxtConst.batchPurchaseCostPerUnit,
              hintText: BatchTxtConst.enterBatchPurchaseCostPerUnit,
              fieldCubit: editBatchCubit.purchaseCostPerUnitFieldCubit,
            ),

            // ----- Batch Base Unit Cost input Field -------
            BatchTextField(
              labelText: BatchTxtConst.batchBaseUnitCost,
              hintText: BatchTxtConst.enterBatchBaseUnitCost,
              fieldCubit: editBatchCubit.baseUnitCostFieldCubit,
            ),

            // ----- Batch Purchase Quantity In Base Unit input Field -------
            BatchTextField(
              labelText: BatchTxtConst.batchPurchaseQuantityInBaseUnit,
              hintText: BatchTxtConst.enterBatchPurchaseQuantityInBaseUnit,
              fieldCubit: editBatchCubit.purchaseQuantityInBaseUnitFieldCubit,
            ),

            // ----- Batch Remaining Quantity In Base Unit input Field -------
            BatchTextField(
              labelText: BatchTxtConst.batchRemainingQuantityInBaseUnit,
              hintText: BatchTxtConst.enterBatchRemainingQuantityInBaseUnit,
              fieldCubit: editBatchCubit.remainingQuantityInBaseUnitFieldCubit,
            ),

            // ----- Batch Expired Date Date Time Picker -------
            AppDatePicker(
              cubit: context.read<EditBatchCubit>().expiredDateFieldCubit,
              labelText: 'Select Expired Date',
              placeholderText: 'Tap to pick Expired Date',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            // ----- Batch Last Sold At Date Time Picker -------
            AppDatePicker(
              cubit: context.read<EditBatchCubit>().lastSoldAtFieldCubit,
              labelText: 'Select Last Sold At',
              placeholderText: 'Tap to pick Last Sold At',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            const SizedBox(height: 8),

            BatchFormSubmitButton(batchId: batch?.batchId),
          ],
        ),
      ),
    );
  }
}
