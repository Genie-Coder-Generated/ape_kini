import 'package:flutter/material.dart';
import 'package:delivery/constants/delivery_txt_const.dart';
import 'delivery_text_field.dart';
import 'delivery_form_submit_button.dart';
import 'package:delivery/domain/entities/delivery_entity.dart';
import 'package:delivery/view_models/edit_delivery_cubit/edit_delivery_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:delivery/views/widgets/delivery_image_picker.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class DeliveryEditForm extends StatelessWidget {
  const DeliveryEditForm({super.key, this.delivery});

  final DeliveryEntity? delivery;

  @override
  Widget build(BuildContext context) {
    final editDeliveryCubit = context.read<EditDeliveryCubit>();
    final formKey = editDeliveryCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditDeliveryCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editDeliveryCubit.state.isUpdate || delivery?.id != null
                  ? DeliveryTxtConst.updateDelivery
                  : DeliveryTxtConst.newDelivery,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Delivery Proof Of Delivery Img Url Picker -------
            DeliveryImagePicker(
              imgUrl: delivery?.proofOfDeliveryImgUrl,
              onChanged: context
                  .read<EditDeliveryCubit>()
                  .proofOfDeliveryImgUrlFieldCubit
                  .selectImage,
            ),

            // ----- Delivery Customer Signature Img Url Picker -------
            DeliveryImagePicker(
              imgUrl: delivery?.customerSignatureImgUrl,
              onChanged: context
                  .read<EditDeliveryCubit>()
                  .customerSignatureImgUrlFieldCubit
                  .selectImage,
            ),

            // ----- Delivery Delivery Fee input Field -------
            DeliveryTextField(
              labelText: DeliveryTxtConst.deliveryDeliveryFee,
              hintText: DeliveryTxtConst.enterDeliveryDeliveryFee,
              fieldCubit: editDeliveryCubit.deliveryFeeFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Delivery Rider Commission input Field -------
            DeliveryTextField(
              labelText: DeliveryTxtConst.deliveryRiderCommission,
              hintText: DeliveryTxtConst.enterDeliveryRiderCommission,
              fieldCubit: editDeliveryCubit.riderCommissionFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Delivery Total Price input Field -------
            DeliveryTextField(
              labelText: DeliveryTxtConst.deliveryTotalPrice,
              hintText: DeliveryTxtConst.enterDeliveryTotalPrice,
              fieldCubit: editDeliveryCubit.totalPriceFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Delivery Rider ID input Field -------
            DeliveryTextField(
              labelText: DeliveryTxtConst.deliveryRiderId,
              hintText: DeliveryTxtConst.enterDeliveryRiderId,
              fieldCubit: editDeliveryCubit.riderIdFieldCubit,
            ),

            // ----- Delivery Rider Name input Field -------
            DeliveryTextField(
              labelText: DeliveryTxtConst.deliveryRiderName,
              hintText: DeliveryTxtConst.enterDeliveryRiderName,
              fieldCubit: editDeliveryCubit.riderNameFieldCubit,
            ),

            // ----- Delivery Rider Img Url input Field -------
            DeliveryTextField(
              labelText: DeliveryTxtConst.deliveryRiderImgUrl,
              hintText: DeliveryTxtConst.enterDeliveryRiderImgUrl,
              fieldCubit: editDeliveryCubit.riderImgUrlFieldCubit,
            ),

            // ----- Delivery Delivery Notes input Field -------
            DeliveryTextField(
              labelText: DeliveryTxtConst.deliveryDeliveryNotes,
              hintText: DeliveryTxtConst.enterDeliveryDeliveryNotes,
              fieldCubit: editDeliveryCubit.deliveryNotesFieldCubit,
            ),

            const SizedBox(height: 8),

            DeliveryFormSubmitButton(deliveryId: delivery?.id),
          ],
        ),
      ),
    );
  }
}
