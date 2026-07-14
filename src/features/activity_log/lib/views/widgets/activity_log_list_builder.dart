import 'package:flutter/material.dart';
import 'package:activity_log/domain/entities/activity_log_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:activity_log/views/widgets/activity_log_list_item.dart';

class ActivityLogListBuilder extends StatelessWidget {
  const ActivityLogListBuilder({super.key, required this.activityLogs});

  final List<ActivityLogEntity> activityLogs;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<ActivityLogEntity>(
      listData: activityLogs,
      child: (ActivityLogEntity activityLog) =>
          ActivityLogListItem(activityLog: activityLog),
    );
  }
}
