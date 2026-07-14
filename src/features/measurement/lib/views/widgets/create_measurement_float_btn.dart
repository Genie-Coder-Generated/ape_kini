import 'package:flutter/material.dart';
import 'package:measurement/views/screens/measurement_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:measurement/view_models/edit_measurement_cubit/edit_measurement_cubit.dart';

class CreateMeasurementFloatBtn extends StatelessWidget {
  const CreateMeasurementFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createMeasurementHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const MeasurementEditScreen(),
        onWillPop: () => context.read<EditMeasurementCubit>().clear(),
      ).show(),
    );
  }
}
