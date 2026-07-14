import 'package:flutter/material.dart';
import 'package:inventory_adjustment/constants/inventory_adjustment_txt_const.dart';
import 'inventory_adjustment_text_field.dart';
import 'inventory_adjustment_form_submit_button.dart';
import 'package:inventory_adjustment/domain/entities/inventory_adjustment_entity.dart';
import 'package:inventory_adjustment/view_models/edit_inventory_adjustment_cubit/edit_inventory_adjustment_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class InventoryAdjustmentEditForm extends StatelessWidget {
  const InventoryAdjustmentEditForm({super.key, this.inventoryAdjustment});

  final InventoryAdjustmentEntity? inventoryAdjustment;

  @override
  Widget build(BuildContext context) {
    final editInventoryAdjustmentCubit =
        context.read<EditInventoryAdjustmentCubit>();
    final formKey = editInventoryAdjustmentCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditInventoryAdjustmentCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editInventoryAdjustmentCubit.state.isUpdate ||
                      inventoryAdjustment?.id != null
                  ? InventoryAdjustmentTxtConst.updateInventoryAdjustment
                  : InventoryAdjustmentTxtConst.newInventoryAdjustment,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- InventoryAdjustment Variant Name input Field -------
            InventoryAdjustmentTextField(
              labelText:
                  InventoryAdjustmentTxtConst.inventoryAdjustmentVariantName,
              hintText: InventoryAdjustmentTxtConst
                  .enterInventoryAdjustmentVariantName,
              fieldCubit: editInventoryAdjustmentCubit.variantNameFieldCubit,
            ),

            // ----- InventoryAdjustment Batch Number input Field -------
            InventoryAdjustmentTextField(
              labelText:
                  InventoryAdjustmentTxtConst.inventoryAdjustmentBatchNumber,
              hintText: InventoryAdjustmentTxtConst
                  .enterInventoryAdjustmentBatchNumber,
              fieldCubit: editInventoryAdjustmentCubit.batchNumberFieldCubit,
            ),

            // ----- InventoryAdjustment Previous Quantity input Field -------
            InventoryAdjustmentTextField(
              labelText: InventoryAdjustmentTxtConst
                  .inventoryAdjustmentPreviousQuantity,
              hintText: InventoryAdjustmentTxtConst
                  .enterInventoryAdjustmentPreviousQuantity,
              fieldCubit:
                  editInventoryAdjustmentCubit.previousQuantityFieldCubit,
            ),

            // ----- InventoryAdjustment Adjusted Quantity input Field -------
            InventoryAdjustmentTextField(
              labelText: InventoryAdjustmentTxtConst
                  .inventoryAdjustmentAdjustedQuantity,
              hintText: InventoryAdjustmentTxtConst
                  .enterInventoryAdjustmentAdjustedQuantity,
              fieldCubit:
                  editInventoryAdjustmentCubit.adjustedQuantityFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- InventoryAdjustment New Quantity input Field -------
            InventoryAdjustmentTextField(
              labelText:
                  InventoryAdjustmentTxtConst.inventoryAdjustmentNewQuantity,
              hintText: InventoryAdjustmentTxtConst
                  .enterInventoryAdjustmentNewQuantity,
              fieldCubit: editInventoryAdjustmentCubit.newQuantityFieldCubit,
            ),

            // ----- InventoryAdjustment Unit Cost input Field -------
            InventoryAdjustmentTextField(
              labelText:
                  InventoryAdjustmentTxtConst.inventoryAdjustmentUnitCost,
              hintText:
                  InventoryAdjustmentTxtConst.enterInventoryAdjustmentUnitCost,
              fieldCubit: editInventoryAdjustmentCubit.unitCostFieldCubit,
            ),

            // ----- InventoryAdjustment Total Value input Field -------
            InventoryAdjustmentTextField(
              labelText:
                  InventoryAdjustmentTxtConst.inventoryAdjustmentTotalValue,
              hintText: InventoryAdjustmentTxtConst
                  .enterInventoryAdjustmentTotalValue,
              fieldCubit: editInventoryAdjustmentCubit.totalValueFieldCubit,
            ),

            // ----- InventoryAdjustment Product ID input Field -------
            InventoryAdjustmentTextField(
              labelText:
                  InventoryAdjustmentTxtConst.inventoryAdjustmentProductId,
              hintText:
                  InventoryAdjustmentTxtConst.enterInventoryAdjustmentProductId,
              fieldCubit: editInventoryAdjustmentCubit.productIdFieldCubit,
            ),

            // ----- InventoryAdjustment Product Name input Field -------
            InventoryAdjustmentTextField(
              labelText:
                  InventoryAdjustmentTxtConst.inventoryAdjustmentProductName,
              hintText: InventoryAdjustmentTxtConst
                  .enterInventoryAdjustmentProductName,
              fieldCubit: editInventoryAdjustmentCubit.productNameFieldCubit,
            ),

            // ----- InventoryAdjustment Product Img Url input Field -------
            InventoryAdjustmentTextField(
              labelText:
                  InventoryAdjustmentTxtConst.inventoryAdjustmentProductImgUrl,
              hintText: InventoryAdjustmentTxtConst
                  .enterInventoryAdjustmentProductImgUrl,
              fieldCubit: editInventoryAdjustmentCubit.productImgUrlFieldCubit,
            ),

            // ----- InventoryAdjustment Adjusted By ID input Field -------
            InventoryAdjustmentTextField(
              labelText:
                  InventoryAdjustmentTxtConst.inventoryAdjustmentAdjustedById,
              hintText: InventoryAdjustmentTxtConst
                  .enterInventoryAdjustmentAdjustedById,
              fieldCubit: editInventoryAdjustmentCubit.adjustedByIdFieldCubit,
            ),

            // ----- InventoryAdjustment Adjusted By Name input Field -------
            InventoryAdjustmentTextField(
              labelText:
                  InventoryAdjustmentTxtConst.inventoryAdjustmentAdjustedByName,
              hintText: InventoryAdjustmentTxtConst
                  .enterInventoryAdjustmentAdjustedByName,
              fieldCubit: editInventoryAdjustmentCubit.adjustedByNameFieldCubit,
            ),

            // ----- InventoryAdjustment Notes input Field -------
            InventoryAdjustmentTextField(
              labelText: InventoryAdjustmentTxtConst.inventoryAdjustmentNotes,
              hintText:
                  InventoryAdjustmentTxtConst.enterInventoryAdjustmentNotes,
              fieldCubit: editInventoryAdjustmentCubit.notesFieldCubit,
            ),

            const SizedBox(height: 8),

            InventoryAdjustmentFormSubmitButton(
                inventoryAdjustmentId: inventoryAdjustment?.id),
          ],
        ),
      ),
    );
  }
}
