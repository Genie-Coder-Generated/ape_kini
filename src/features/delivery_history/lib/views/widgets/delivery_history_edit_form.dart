import 'package:flutter/material.dart';
import 'package:delivery_history/constants/delivery_history_txt_const.dart';
import 'delivery_history_text_field.dart';
import 'delivery_history_form_submit_button.dart';
import 'package:delivery_history/domain/entities/delivery_history_entity.dart';
import 'package:delivery_history/view_models/edit_delivery_history_cubit/edit_delivery_history_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class DeliveryHistoryEditForm extends StatelessWidget {
  const DeliveryHistoryEditForm({super.key, this.deliveryHistory});

  final DeliveryHistoryEntity? deliveryHistory;

  @override
  Widget build(BuildContext context) {
    final editDeliveryHistoryCubit = context.read<EditDeliveryHistoryCubit>();
    final formKey = editDeliveryHistoryCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditDeliveryHistoryCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editDeliveryHistoryCubit.state.isUpdate ||
                      deliveryHistory?.id != null
                  ? DeliveryHistoryTxtConst.updateDeliveryHistory
                  : DeliveryHistoryTxtConst.newDeliveryHistory,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- DeliveryHistory Delivery Fee input Field -------
            DeliveryHistoryTextField(
              labelText: DeliveryHistoryTxtConst.deliveryHistoryDeliveryFee,
              hintText: DeliveryHistoryTxtConst.enterDeliveryHistoryDeliveryFee,
              fieldCubit: editDeliveryHistoryCubit.deliveryFeeFieldCubit,
            ),

            // ----- DeliveryHistory Tip Amount input Field -------
            DeliveryHistoryTextField(
              labelText: DeliveryHistoryTxtConst.deliveryHistoryTipAmount,
              hintText: DeliveryHistoryTxtConst.enterDeliveryHistoryTipAmount,
              fieldCubit: editDeliveryHistoryCubit.tipAmountFieldCubit,
            ),

            // ----- DeliveryHistory Distance Km input Field -------
            DeliveryHistoryTextField(
              labelText: DeliveryHistoryTxtConst.deliveryHistoryDistanceKm,
              hintText: DeliveryHistoryTxtConst.enterDeliveryHistoryDistanceKm,
              fieldCubit: editDeliveryHistoryCubit.distanceKmFieldCubit,
            ),

            // ----- DeliveryHistory Picked Up At Date Time Picker -------
            AppDatePicker(
              cubit:
                  context.read<EditDeliveryHistoryCubit>().pickedUpAtFieldCubit,
              labelText: 'Select Picked Up At',
              placeholderText: 'Tap to pick Picked Up At',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            // ----- DeliveryHistory Delivered At Date Time Picker -------
            AppDatePicker(
              cubit: context
                  .read<EditDeliveryHistoryCubit>()
                  .deliveredAtFieldCubit,
              labelText: 'Select Delivered At',
              placeholderText: 'Tap to pick Delivered At',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            // ----- DeliveryHistory Customer ID input Field -------
            DeliveryHistoryTextField(
              labelText: DeliveryHistoryTxtConst.deliveryHistoryCustomerId,
              hintText: DeliveryHistoryTxtConst.enterDeliveryHistoryCustomerId,
              fieldCubit: editDeliveryHistoryCubit.customerIdFieldCubit,
            ),

            // ----- DeliveryHistory Customer Name input Field -------
            DeliveryHistoryTextField(
              labelText: DeliveryHistoryTxtConst.deliveryHistoryCustomerName,
              hintText:
                  DeliveryHistoryTxtConst.enterDeliveryHistoryCustomerName,
              fieldCubit: editDeliveryHistoryCubit.customerNameFieldCubit,
            ),

            // ----- DeliveryHistory Customer Phone input Field -------
            DeliveryHistoryTextField(
              labelText: DeliveryHistoryTxtConst.deliveryHistoryCustomerPhone,
              hintText:
                  DeliveryHistoryTxtConst.enterDeliveryHistoryCustomerPhone,
              fieldCubit: editDeliveryHistoryCubit.customerPhoneFieldCubit,
            ),

            // ----- DeliveryHistory Customer Address input Field -------
            DeliveryHistoryTextField(
              labelText: DeliveryHistoryTxtConst.deliveryHistoryCustomerAddress,
              hintText:
                  DeliveryHistoryTxtConst.enterDeliveryHistoryCustomerAddress,
              fieldCubit: editDeliveryHistoryCubit.customerAddressFieldCubit,
            ),

            // ----- DeliveryHistory Shop ID input Field -------
            DeliveryHistoryTextField(
              labelText: DeliveryHistoryTxtConst.deliveryHistoryShopId,
              hintText: DeliveryHistoryTxtConst.enterDeliveryHistoryShopId,
              fieldCubit: editDeliveryHistoryCubit.shopIdFieldCubit,
            ),

            // ----- DeliveryHistory Shop Name input Field -------
            DeliveryHistoryTextField(
              labelText: DeliveryHistoryTxtConst.deliveryHistoryShopName,
              hintText: DeliveryHistoryTxtConst.enterDeliveryHistoryShopName,
              fieldCubit: editDeliveryHistoryCubit.shopNameFieldCubit,
            ),

            // ----- DeliveryHistory Shop Address input Field -------
            DeliveryHistoryTextField(
              labelText: DeliveryHistoryTxtConst.deliveryHistoryShopAddress,
              hintText: DeliveryHistoryTxtConst.enterDeliveryHistoryShopAddress,
              fieldCubit: editDeliveryHistoryCubit.shopAddressFieldCubit,
            ),

            // ----- DeliveryHistory Notes input Field -------
            DeliveryHistoryTextField(
              labelText: DeliveryHistoryTxtConst.deliveryHistoryNotes,
              hintText: DeliveryHistoryTxtConst.enterDeliveryHistoryNotes,
              fieldCubit: editDeliveryHistoryCubit.notesFieldCubit,
            ),

            const SizedBox(height: 8),

            DeliveryHistoryFormSubmitButton(
                deliveryHistoryId: deliveryHistory?.id),
          ],
        ),
      ),
    );
  }
}
