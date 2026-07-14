import 'package:flutter/material.dart';
import 'package:order_item/views/screens/order_item_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:order_item/view_models/edit_order_item_cubit/edit_order_item_cubit.dart';

class CreateOrderItemFloatBtn extends StatelessWidget {
  const CreateOrderItemFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createOrderItemHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const OrderItemEditScreen(),
        onWillPop: () => context.read<EditOrderItemCubit>().clear(),
      ).show(),
    );
  }
}
