import 'package:flutter/material.dart';
import 'package:due/views/screens/due_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:due/view_models/edit_due_cubit/edit_due_cubit.dart';

class CreateDueFloatBtn extends StatelessWidget {
  const CreateDueFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createDueHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const DueEditScreen(),
        onWillPop: () => context.read<EditDueCubit>().clear(),
      ).show(),
    );
  }
}
