import 'package:flutter/material.dart';
import 'package:salary/views/screens/salary_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:salary/view_models/edit_salary_cubit/edit_salary_cubit.dart';

class CreateSalaryFloatBtn extends StatelessWidget {
  const CreateSalaryFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createSalaryHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const SalaryEditScreen(),
        onWillPop: () => context.read<EditSalaryCubit>().clear(),
      ).show(),
    );
  }
}
