import 'package:flutter/material.dart';
import 'package:notification/domain/entities/notification_entity.dart';
import 'package:notification/views/widgets/notification_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class NotificationDetailsListBuilder extends StatelessWidget {
  const NotificationDetailsListBuilder(
      {super.key, required this.notifications});

  final List<NotificationEntity> notifications;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<NotificationEntity>(
      child: Column(
        children: notifications
            .map((NotificationEntity notification) =>
                NotificationDetailsListItem(notification: notification))
            .toList(),
      ),
    );
  }
}
