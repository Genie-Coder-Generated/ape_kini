import 'package:flutter/material.dart';
import 'package:delivery/views/screens/delivery_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery/view_models/edit_delivery_cubit/edit_delivery_cubit.dart';

class CreateDeliveryFloatBtn extends StatelessWidget {
  const CreateDeliveryFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createDeliveryHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const DeliveryEditScreen(),
        onWillPop: () => context.read<EditDeliveryCubit>().clear(),
      ).show(),
    );
  }
}
