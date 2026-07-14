import 'package:flutter/material.dart';
import 'package:order/views/screens/order_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:order/view_models/edit_order_cubit/edit_order_cubit.dart';

class CreateOrderFloatBtn extends StatelessWidget {
  const CreateOrderFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createOrderHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const OrderEditScreen(),
        onWillPop: () => context.read<EditOrderCubit>().clear(),
      ).show(),
    );
  }
}
