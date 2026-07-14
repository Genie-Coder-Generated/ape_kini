import 'package:flutter/material.dart';
import 'package:activity_log/views/screens/activity_log_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:activity_log/view_models/edit_activity_log_cubit/edit_activity_log_cubit.dart';

class CreateActivityLogFloatBtn extends StatelessWidget {
  const CreateActivityLogFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createActivityLogHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const ActivityLogEditScreen(),
        onWillPop: () => context.read<EditActivityLogCubit>().clear(),
      ).show(),
    );
  }
}
