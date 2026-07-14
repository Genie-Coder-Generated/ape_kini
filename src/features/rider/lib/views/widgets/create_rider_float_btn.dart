import 'package:flutter/material.dart';
import 'package:rider/views/screens/rider_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rider/view_models/edit_rider_cubit/edit_rider_cubit.dart';

class CreateRiderFloatBtn extends StatelessWidget {
  const CreateRiderFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createRiderHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const RiderEditScreen(),
        onWillPop: () => context.read<EditRiderCubit>().clear(),
      ).show(),
    );
  }
}
