import 'package:flutter/material.dart';
import 'package:staff/views/screens/staff_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:staff/view_models/edit_staff_cubit/edit_staff_cubit.dart';

class CreateStaffFloatBtn extends StatelessWidget {
  const CreateStaffFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createStaffHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const StaffEditScreen(),
        onWillPop: () => context.read<EditStaffCubit>().clear(),
      ).show(),
    );
  }
}
