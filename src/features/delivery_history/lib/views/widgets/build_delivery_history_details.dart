import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery_history/domain/entities/delivery_history_entity.dart';
import 'package:delivery_history/view_models/delivery_history_selection_cubit/delivery_history_selection_cubit.dart';
import 'package:delivery_history/view_models/edit_delivery_history_cubit/edit_delivery_history_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:delivery_history/constants/delivery_history_txt_const.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BuildDeliveryHistoryDetails extends StatelessWidget {
  const BuildDeliveryHistoryDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeliveryHistorySelectionCubit,
        DeliveryHistorySelectionState>(
      builder: (context, state) {
        if (state is DeliveryHistorySelected) {
          final DeliveryHistoryEntity deliveryHistory =
              state.deliveryHistoryEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- DeliveryHistory DeliveryFee Info -------
              Text(deliveryHistory.deliveryFee.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- DeliveryHistory TipAmount Info -------
              Text(deliveryHistory.tipAmount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- DeliveryHistory DistanceKm Info -------
              Text(deliveryHistory.distanceKm.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- DeliveryHistory PickedUpAt Date Time Picker -------
              // ---- todo! make DeliveryHistoryDatePicker widget
              AppDatePicker(
                cubit: context
                    .read<EditDeliveryHistoryCubit>()
                    .pickedUpAtFieldCubit,
                labelText: 'Select Picked Up At',
                placeholderText: 'Tap to pick Picked Up At',
                formatter: DateFormat('yyyy-MM-dd'),
              ),

              // ----- DeliveryHistory DeliveredAt Date Time Picker -------
              // ---- todo! make DeliveryHistoryDatePicker widget
              AppDatePicker(
                cubit: context
                    .read<EditDeliveryHistoryCubit>()
                    .deliveredAtFieldCubit,
                labelText: 'Select Delivered At',
                placeholderText: 'Tap to pick Delivered At',
                formatter: DateFormat('yyyy-MM-dd'),
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(
              title: 'No deliveryHistory selected.');
        }
      },
    );
  }
}
