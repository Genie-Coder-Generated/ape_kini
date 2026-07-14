import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notification/assets/mock_data/fake_notification_data.dart';
import 'package:notification/view_models/save_notification_list_cubit/save_notification_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class NotificationListSaveRequestForm extends StatelessWidget {
  const NotificationListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveNotificationListCubit>()
            .saveNotifications(notifications: fakeNotifications),
      ),
    );
  }
}
