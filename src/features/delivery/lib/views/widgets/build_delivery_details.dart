import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery/domain/entities/delivery_entity.dart';
import 'package:delivery/view_models/delivery_selection_cubit/delivery_selection_cubit.dart';
import 'package:delivery/view_models/edit_delivery_cubit/edit_delivery_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:delivery/constants/delivery_txt_const.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'delivery_image_picker.dart';

class BuildDeliveryDetails extends StatelessWidget {
  const BuildDeliveryDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeliverySelectionCubit, DeliverySelectionState>(
      builder: (context, state) {
        if (state is DeliverySelected) {
          final DeliveryEntity delivery = state.deliveryEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Delivery ProofOfDeliveryImgUrl -------
              if (delivery.proofOfDeliveryImgUrl == null)
                DeliveryImagePicker(imgUrl: delivery.proofOfDeliveryImgUrl),
              if (delivery.proofOfDeliveryImgUrl != null)
                AppCircleAvatar(
                    imageSource: delivery.proofOfDeliveryImgUrl, radius: 100),

              // ----- Delivery CustomerSignatureImgUrl -------
              if (delivery.customerSignatureImgUrl == null)
                DeliveryImagePicker(imgUrl: delivery.customerSignatureImgUrl),
              if (delivery.customerSignatureImgUrl != null)
                AppCircleAvatar(
                    imageSource: delivery.customerSignatureImgUrl, radius: 100),

              // ----- Delivery DeliveryFee Info -------
              Text(delivery.deliveryFee.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Delivery RiderCommission Info -------
              Text(delivery.riderCommission.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Delivery TotalPrice Info -------
              Text(delivery.totalPrice.toString(),
                  style: AppTextStyles.titleLarge),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No delivery selected.');
        }
      },
    );
  }
}
