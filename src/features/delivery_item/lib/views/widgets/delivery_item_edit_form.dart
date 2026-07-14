import 'package:flutter/material.dart';
import 'package:delivery_item/constants/delivery_item_txt_const.dart';
import 'delivery_item_text_field.dart';
import 'delivery_item_form_submit_button.dart';
import 'package:delivery_item/domain/entities/delivery_item_entity.dart';
import 'package:delivery_item/view_models/edit_delivery_item_cubit/edit_delivery_item_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

class DeliveryItemEditForm extends StatelessWidget {
  const DeliveryItemEditForm({super.key, this.deliveryItem});

  final DeliveryItemEntity? deliveryItem;

  @override
  Widget build(BuildContext context) {
    final editDeliveryItemCubit = context.read<EditDeliveryItemCubit>();
    final formKey = editDeliveryItemCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditDeliveryItemCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editDeliveryItemCubit.state.isUpdate || deliveryItem?.id != null
                  ? DeliveryItemTxtConst.updateDeliveryItem
                  : DeliveryItemTxtConst.newDeliveryItem,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- DeliveryItem Delivered Qty input Field -------
            DeliveryItemTextField(
              labelText: DeliveryItemTxtConst.deliveryItemDeliveredQty,
              hintText: DeliveryItemTxtConst.enterDeliveryItemDeliveredQty,
              fieldCubit: editDeliveryItemCubit.deliveredQtyFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- DeliveryItem Is Return Switch Button -------
            AppSwitchCard(
              title: DeliveryItemTxtConst.setDeliveryItemIsReturn,
              activeTxt: DeliveryItemTxtConst.deliveryItemIsReturn,
              disableTxt: DeliveryItemTxtConst.deliveryItemNotIsReturn,
              onChanged: (bool value) => context
                  .read<EditDeliveryItemCubit>()
                  .isReturnSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditDeliveryItemCubit>()
                  .isReturnSwitchCubit
                  .state
                  .value,
            ),

            // ----- DeliveryItem Product Name input Field -------
            DeliveryItemTextField(
              labelText: DeliveryItemTxtConst.deliveryItemProductName,
              hintText: DeliveryItemTxtConst.enterDeliveryItemProductName,
              fieldCubit: editDeliveryItemCubit.productNameFieldCubit,
            ),

            // ----- DeliveryItem Product Img Url Picker -------
            DeliveryItemImagePicker(
              imgUrl: deliveryItem?.product?.imgUrl,
              onChanged: context
                  .read<EditDeliveryItemCubit>()
                  .productImgUrlFieldCubit
                  .selectImage,
            ),

            // ----- DeliveryItem Selected Unit Unit Name input Field -------
            DeliveryItemTextField(
              labelText: DeliveryItemTxtConst.deliveryItemSelectedUnitUnitName,
              hintText:
                  DeliveryItemTxtConst.enterDeliveryItemSelectedUnitUnitName,
              fieldCubit: editDeliveryItemCubit.selectedUnitUnitNameFieldCubit,
            ),

            // ----- DeliveryItem Selected Unit Short Name input Field -------
            DeliveryItemTextField(
              labelText: DeliveryItemTxtConst.deliveryItemSelectedUnitShortName,
              hintText:
                  DeliveryItemTxtConst.enterDeliveryItemSelectedUnitShortName,
              fieldCubit: editDeliveryItemCubit.selectedUnitShortNameFieldCubit,
            ),

            // ----- DeliveryItem Selected Unit Conversion Factor input Field -------
            DeliveryItemTextField(
              labelText:
                  DeliveryItemTxtConst.deliveryItemSelectedUnitConversionFactor,
              hintText: DeliveryItemTxtConst
                  .enterDeliveryItemSelectedUnitConversionFactor,
              fieldCubit:
                  editDeliveryItemCubit.selectedUnitConversionFactorFieldCubit,
            ),

            const SizedBox(height: 8),

            DeliveryItemFormSubmitButton(deliveryItemId: deliveryItem?.id),
          ],
        ),
      ),
    );
  }
}
