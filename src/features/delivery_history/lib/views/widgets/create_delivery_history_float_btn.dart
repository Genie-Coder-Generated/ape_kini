import 'package:flutter/material.dart';
import 'package:delivery_history/views/screens/delivery_history_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery_history/view_models/edit_delivery_history_cubit/edit_delivery_history_cubit.dart';

class CreateDeliveryHistoryFloatBtn extends StatelessWidget {
  const CreateDeliveryHistoryFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createDeliveryHistoryHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const DeliveryHistoryEditScreen(),
        onWillPop: () => context.read<EditDeliveryHistoryCubit>().clear(),
      ).show(),
    );
  }
}
