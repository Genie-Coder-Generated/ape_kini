import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notification/view_models/edit_notification_cubit/edit_notification_cubit.dart';
import 'package:notification/view_models/notification_selection_cubit/notification_selection_cubit.dart';
import 'package:notification/domain/entities/notification_entity.dart';
import 'package:notification/views/widgets/notification_edit_form.dart';

class NotificationEditScreen extends StatelessWidget {
  const NotificationEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationSelectionCubit, NotificationSelectionState>(
      builder: (context, state) {
        final NotificationEntity? notification =
            _getSelectedNotification(state);

        return WidgetInitializer<NotificationEntity?>(
          args: notification,
          onInit: (entity) =>
              context.read<EditNotificationCubit>().initialize(entity),
          // Notification Edit Form to Add or Update Notification Info
          child: NotificationEditForm(notification: notification),
        );
      },
    );
  }

  NotificationEntity? _getSelectedNotification(
      NotificationSelectionState state) {
    return state is NotificationSelected ? state.notificationEntity : null;
  }
}
