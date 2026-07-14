import 'package:flutter/material.dart';
import 'package:branch/views/screens/branch_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:branch/view_models/edit_branch_cubit/edit_branch_cubit.dart';

class CreateBranchFloatBtn extends StatelessWidget {
  const CreateBranchFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createBranchHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const BranchEditScreen(),
        onWillPop: () => context.read<EditBranchCubit>().clear(),
      ).show(),
    );
  }
}
