import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery_address/domain/entities/delivery_address_entity.dart';
import 'package:delivery_address/view_models/delivery_address_selection_cubit/delivery_address_selection_cubit.dart';
import 'package:delivery_address/view_models/edit_delivery_address_cubit/edit_delivery_address_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:delivery_address/constants/delivery_address_txt_const.dart';

class BuildDeliveryAddressDetails extends StatelessWidget {
  const BuildDeliveryAddressDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeliveryAddressSelectionCubit,
        DeliveryAddressSelectionState>(
      builder: (context, state) {
        if (state is DeliveryAddressSelected) {
          final DeliveryAddressEntity deliveryAddress =
              state.deliveryAddressEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- DeliveryAddress Label Info -------
              Text(deliveryAddress.label ?? 'No label Available',
                  style: AppTextStyles.titleLarge),
            ],
          );
        } else {
          return const StateMessageBuilder(
              title: 'No deliveryAddress selected.');
        }
      },
    );
  }
}
