import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notification/domain/entities/notification_entity.dart';
import 'package:notification/view_models/notification_selection_cubit/notification_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class NotificationDetailsListItem extends StatelessWidget {
  const NotificationDetailsListItem({
    super.key,
    required this.notification,
  });

  final NotificationEntity notification;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<NotificationSelectionCubit>()
          .selectNotification(notificationEntity: notification),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              AppCircleAvatar(imageSource: notification.imgUrl),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notification.title ?? 'Title',
                      style: AppTextStyles.titleSmall,
                    ),
                    Text(
                      notification.message ?? 'Message',
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),
              Text(
                notification.createdAt?.toTimeAgo ?? '',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
