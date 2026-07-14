import 'package:flutter/material.dart';
import 'package:rider/constants/rider_txt_const.dart';
import 'rider_text_field.dart';
import 'rider_form_submit_button.dart';
import 'package:rider/domain/entities/rider_entity.dart';
import 'package:rider/view_models/edit_rider_cubit/edit_rider_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:rider/views/widgets/rider_image_picker.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class RiderEditForm extends StatelessWidget {
  const RiderEditForm({super.key, this.rider});

  final RiderEntity? rider;

  @override
  Widget build(BuildContext context) {
    final editRiderCubit = context.read<EditRiderCubit>();
    final formKey = editRiderCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditRiderCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editRiderCubit.state.isUpdate || rider?.id != null
                  ? RiderTxtConst.updateRider
                  : RiderTxtConst.newRider,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Rider Img Url Picker -------
            RiderImagePicker(
              imgUrl: rider?.imgUrl,
              onChanged:
                  context.read<EditRiderCubit>().imgUrlFieldCubit.selectImage,
            ),

            // ----- Rider Name input Field -------
            RiderTextField(
              labelText: RiderTxtConst.riderName,
              hintText: RiderTxtConst.enterRiderName,
              fieldCubit: editRiderCubit.nameFieldCubit,
              keyboardType: TextInputType.name,
            ),

            // ----- Rider Vehicle Number input Field -------
            RiderTextField(
              labelText: RiderTxtConst.riderVehicleNumber,
              hintText: RiderTxtConst.enterRiderVehicleNumber,
              fieldCubit: editRiderCubit.vehicleNumberFieldCubit,
              keyboardType: TextInputType.name,
            ),

            // ----- Rider Phone input Field -------
            RiderTextField(
              labelText: RiderTxtConst.riderPhone,
              hintText: RiderTxtConst.enterRiderPhone,
              fieldCubit: editRiderCubit.phoneFieldCubit,
              keyboardType: TextInputType.phone,
            ),

            // ----- Rider Current Orders input Field -------
            RiderTextField(
              labelText: RiderTxtConst.riderCurrentOrders,
              hintText: RiderTxtConst.enterRiderCurrentOrders,
              fieldCubit: editRiderCubit.currentOrdersFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Rider Completed Deliveries input Field -------
            RiderTextField(
              labelText: RiderTxtConst.riderCompletedDeliveries,
              hintText: RiderTxtConst.enterRiderCompletedDeliveries,
              fieldCubit: editRiderCubit.completedDeliveriesFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Rider Rating input Field -------
            RiderTextField(
              labelText: RiderTxtConst.riderRating,
              hintText: RiderTxtConst.enterRiderRating,
              fieldCubit: editRiderCubit.ratingFieldCubit,
            ),

            // ----- Rider Is Available Switch Button -------
            AppSwitchCard(
              title: RiderTxtConst.setRiderIsAvailable,
              activeTxt: RiderTxtConst.riderIsAvailable,
              disableTxt: RiderTxtConst.riderNotIsAvailable,
              onChanged: (bool value) => context
                  .read<EditRiderCubit>()
                  .isAvailableSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditRiderCubit>()
                  .isAvailableSwitchCubit
                  .state
                  .value,
            ),

            // ----- Rider Address Street input Field -------
            RiderTextField(
              labelText: RiderTxtConst.riderAddressStreet,
              hintText: RiderTxtConst.enterRiderAddressStreet,
              fieldCubit: editRiderCubit.addressStreetFieldCubit,
            ),

            // ----- Rider Address City input Field -------
            RiderTextField(
              labelText: RiderTxtConst.riderAddressCity,
              hintText: RiderTxtConst.enterRiderAddressCity,
              fieldCubit: editRiderCubit.addressCityFieldCubit,
            ),

            // ----- Rider Address Area input Field -------
            RiderTextField(
              labelText: RiderTxtConst.riderAddressArea,
              hintText: RiderTxtConst.enterRiderAddressArea,
              fieldCubit: editRiderCubit.addressAreaFieldCubit,
            ),

            const SizedBox(height: 8),

            RiderFormSubmitButton(riderId: rider?.id),
          ],
        ),
      ),
    );
  }
}
