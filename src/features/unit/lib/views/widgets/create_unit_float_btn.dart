import 'package:flutter/material.dart';
import 'package:unit/views/screens/unit_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unit/view_models/edit_unit_cubit/edit_unit_cubit.dart';

class CreateUnitFloatBtn extends StatelessWidget {
  const CreateUnitFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createUnitHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const UnitEditScreen(),
        onWillPop: () => context.read<EditUnitCubit>().clear(),
      ).show(),
    );
  }
}
