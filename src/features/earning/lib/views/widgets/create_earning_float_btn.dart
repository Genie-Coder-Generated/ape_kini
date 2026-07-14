import 'package:flutter/material.dart';
import 'package:earning/views/screens/earning_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:earning/view_models/edit_earning_cubit/edit_earning_cubit.dart';

class CreateEarningFloatBtn extends StatelessWidget {
  const CreateEarningFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createEarningHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const EarningEditScreen(),
        onWillPop: () => context.read<EditEarningCubit>().clear(),
      ).show(),
    );
  }
}
