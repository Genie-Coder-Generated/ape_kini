import 'package:flutter/material.dart';
import 'package:delivery_item/views/screens/delivery_item_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery_item/view_models/edit_delivery_item_cubit/edit_delivery_item_cubit.dart';

class CreateDeliveryItemFloatBtn extends StatelessWidget {
  const CreateDeliveryItemFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createDeliveryItemHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const DeliveryItemEditScreen(),
        onWillPop: () => context.read<EditDeliveryItemCubit>().clear(),
      ).show(),
    );
  }
}
