import 'package:flutter/material.dart';
import 'package:system_announcement/views/screens/system_announcement_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:system_announcement/view_models/edit_system_announcement_cubit/edit_system_announcement_cubit.dart';

class CreateSystemAnnouncementFloatBtn extends StatelessWidget {
  const CreateSystemAnnouncementFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createSystemAnnouncementHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const SystemAnnouncementEditScreen(),
        onWillPop: () => context.read<EditSystemAnnouncementCubit>().clear(),
      ).show(),
    );
  }
}
