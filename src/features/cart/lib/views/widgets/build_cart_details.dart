import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cart/domain/entities/cart_entity.dart';
import 'package:cart/view_models/cart_selection_cubit/cart_selection_cubit.dart';
import 'package:cart/view_models/edit_cart_cubit/edit_cart_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:cart/constants/cart_txt_const.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BuildCartDetails extends StatelessWidget {
  const BuildCartDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartSelectionCubit, CartSelectionState>(
      builder: (context, state) {
        if (state is CartSelected) {
          final CartEntity cart = state.cartEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Cart GrandTotal Info -------
              Text(cart.grandTotal.toString(), style: AppTextStyles.titleLarge),

              // ----- Cart SubTotal Info -------
              Text(cart.subTotal.toString(), style: AppTextStyles.titleLarge),

              // ----- Cart DiscountTotal Info -------
              Text(cart.discountTotal.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Cart VatTotal Info -------
              Text(cart.vatTotal.toString(), style: AppTextStyles.titleLarge),

              // ----- Cart DeliveryCharge Info -------
              Text(cart.deliveryCharge.toString(),
                  style: AppTextStyles.titleLarge),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No cart selected.');
        }
      },
    );
  }
}
