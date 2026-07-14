import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rider/domain/entities/rider_entity.dart';
import 'package:rider/view_models/rider_selection_cubit/rider_selection_cubit.dart';
import 'package:rider/view_models/edit_rider_cubit/edit_rider_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:rider/constants/rider_txt_const.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'rider_image_picker.dart';

class BuildRiderDetails extends StatelessWidget {
  const BuildRiderDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RiderSelectionCubit, RiderSelectionState>(
      builder: (context, state) {
        if (state is RiderSelected) {
          final RiderEntity rider = state.riderEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Rider ImgUrl -------
              if (rider.imgUrl == null) RiderImagePicker(imgUrl: rider.imgUrl),
              if (rider.imgUrl != null)
                AppCircleAvatar(imageSource: rider.imgUrl, radius: 100),

              // ----- Rider Name Info -------
              Text(rider.name ?? 'No name Available',
                  style: AppTextStyles.titleLarge),

              // ----- Rider VehicleNumber Info -------
              Text(rider.vehicleNumber ?? 'No vehicleNumber Available',
                  style: AppTextStyles.titleLarge),

              // ----- Rider CurrentOrders Info -------
              Text(rider.currentOrders.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Rider CompletedDeliveries Info -------
              Text(rider.completedDeliveries.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Rider Rating Info -------
              Text(rider.rating.toString(), style: AppTextStyles.titleLarge),

              // ----- Rider IsAvailable Switch Button -------
              AppSwitchCard(
                title: RiderTxtConst.setRiderIsAvailable,
                activeTxt: RiderTxtConst.riderIsAvailable,
                disableTxt: RiderTxtConst.riderNotIsAvailable,
                onChanged: (bool isAvailable) => context
                    .read<EditRiderCubit>()
                    .isAvailableSwitchCubit
                    .onChanged(isAvailable),
                initSwitched: context
                    .read<EditRiderCubit>()
                    .isAvailableSwitchCubit
                    .state
                    .value,
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No rider selected.');
        }
      },
    );
  }
}
