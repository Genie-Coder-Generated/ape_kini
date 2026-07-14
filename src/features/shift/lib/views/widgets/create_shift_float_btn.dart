import 'package:flutter/material.dart';
import 'package:shift/views/screens/shift_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shift/view_models/edit_shift_cubit/edit_shift_cubit.dart';

class CreateShiftFloatBtn extends StatelessWidget {
  const CreateShiftFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createShiftHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const ShiftEditScreen(),
        onWillPop: () => context.read<EditShiftCubit>().clear(),
      ).show(),
    );
  }
}
