import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop/domain/entities/shop_entity.dart';
import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';
import 'package:shop/view_models/edit_shop_cubit/edit_shop_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:shop/constants/shop_txt_const.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BuildShopDetails extends StatelessWidget {
  const BuildShopDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ShopSelectionCubit, ShopSelectionState>(
      builder: (context, state) {
        if (state is ShopSelected) {
          final ShopEntity shop = state.shopEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [],
          );
        } else {
          return const StateMessageBuilder(title: 'No shop selected.');
        }
      },
    );
  }
}
