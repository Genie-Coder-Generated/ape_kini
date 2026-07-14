import 'package:flutter/material.dart';
import 'package:notification/views/screens/notification_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notification/view_models/edit_notification_cubit/edit_notification_cubit.dart';

class CreateNotificationFloatBtn extends StatelessWidget {
  const CreateNotificationFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createNotificationHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const NotificationEditScreen(),
        onWillPop: () => context.read<EditNotificationCubit>().clear(),
      ).show(),
    );
  }
}
