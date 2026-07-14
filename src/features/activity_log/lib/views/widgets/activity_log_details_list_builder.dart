import 'package:flutter/material.dart';
import 'package:activity_log/domain/entities/activity_log_entity.dart';
import 'package:activity_log/views/widgets/activity_log_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class ActivityLogDetailsListBuilder extends StatelessWidget {
  const ActivityLogDetailsListBuilder({super.key, required this.activityLogs});

  final List<ActivityLogEntity> activityLogs;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<ActivityLogEntity>(
      child: Column(
        children: activityLogs
            .map((ActivityLogEntity activityLog) =>
                ActivityLogDetailsListItem(activityLog: activityLog))
            .toList(),
      ),
    );
  }
}
