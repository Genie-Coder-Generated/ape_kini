import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cart_item/domain/entities/cart_item_entity.dart';
import 'package:cart_item/view_models/cart_item_selection_cubit/cart_item_selection_cubit.dart';
import 'package:cart_item/view_models/edit_cart_item_cubit/edit_cart_item_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:cart_item/constants/cart_item_txt_const.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BuildCartItemDetails extends StatelessWidget {
  const BuildCartItemDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartItemSelectionCubit, CartItemSelectionState>(
      builder: (context, state) {
        if (state is CartItemSelected) {
          final CartItemEntity cartItem = state.cartItemEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- CartItem Quantity Info -------
              Text(cartItem.quantity.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- CartItem TotalWeight Info -------
              Text(cartItem.totalWeight.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- CartItem SubTotal Info -------
              Text(cartItem.subTotal.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- CartItem TotalDiscount Info -------
              Text(cartItem.totalDiscount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- CartItem TotalVat Info -------
              Text(cartItem.totalVat.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- CartItem GrandTotal Info -------
              Text(cartItem.grandTotal.toString(),
                  style: AppTextStyles.titleLarge),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No cartItem selected.');
        }
      },
    );
  }
}
