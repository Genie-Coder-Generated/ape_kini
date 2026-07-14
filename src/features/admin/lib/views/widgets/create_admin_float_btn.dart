import 'package:flutter/material.dart';
import 'package:admin/views/screens/admin_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:admin/view_models/edit_admin_cubit/edit_admin_cubit.dart';

class CreateAdminFloatBtn extends StatelessWidget {
  const CreateAdminFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createAdminHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const AdminEditScreen(),
        onWillPop: () => context.read<EditAdminCubit>().clear(),
      ).show(),
    );
  }
}
