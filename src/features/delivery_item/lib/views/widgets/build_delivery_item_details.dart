import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery_item/domain/entities/delivery_item_entity.dart';
import 'package:delivery_item/view_models/delivery_item_selection_cubit/delivery_item_selection_cubit.dart';
import 'package:delivery_item/view_models/edit_delivery_item_cubit/edit_delivery_item_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:delivery_item/constants/delivery_item_txt_const.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

class BuildDeliveryItemDetails extends StatelessWidget {
  const BuildDeliveryItemDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeliveryItemSelectionCubit, DeliveryItemSelectionState>(
      builder: (context, state) {
        if (state is DeliveryItemSelected) {
          final DeliveryItemEntity deliveryItem = state.deliveryItemEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- DeliveryItem DeliveredQty Info -------
              Text(deliveryItem.deliveredQty.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- DeliveryItem IsReturn Switch Button -------
              AppSwitchCard(
                title: DeliveryItemTxtConst.setDeliveryItemIsReturn,
                activeTxt: DeliveryItemTxtConst.deliveryItemIsReturn,
                disableTxt: DeliveryItemTxtConst.deliveryItemNotIsReturn,
                onChanged: (bool isReturn) => context
                    .read<EditDeliveryItemCubit>()
                    .isReturnSwitchCubit
                    .onChanged(isReturn),
                initSwitched: context
                    .read<EditDeliveryItemCubit>()
                    .isReturnSwitchCubit
                    .state
                    .value,
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No deliveryItem selected.');
        }
      },
    );
  }
}
