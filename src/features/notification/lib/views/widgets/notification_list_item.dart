import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notification/domain/entities/notification_entity.dart';
import 'package:notification/view_models/notification_selection_cubit/notification_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class NotificationListItem extends StatelessWidget {
  const NotificationListItem({super.key, required this.notification});

  final NotificationEntity notification;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0.2,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListTile(
          onTap: () => context
              .read<NotificationSelectionCubit>()
              .selectNotification(notificationEntity: notification),
          leading: AppCircleAvatar(imageSource: notification.imgUrl),
          title: Text(
            notification.title ?? 'Title',
            style: AppTextStyles.titleSmall,
          ),
          subtitle: Text(
            notification.message ?? 'Message',
            style: AppTextStyles.subtitle,
          ),
          trailing: Text(
            notification.createdAt?.toTimeAgo ?? '',
            style: AppTextStyles.caption,
          ),
        ),
      ),
    );
  }
}
