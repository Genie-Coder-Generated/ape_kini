import 'package:flutter/material.dart';
import 'package:notification/domain/entities/notification_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:notification/views/widgets/notification_list_item.dart';

class NotificationListBuilder extends StatelessWidget {
  const NotificationListBuilder({super.key, required this.notifications});

  final List<NotificationEntity> notifications;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<NotificationEntity>(
      listData: notifications,
      child: (NotificationEntity notification) =>
          NotificationListItem(notification: notification),
    );
  }
}
