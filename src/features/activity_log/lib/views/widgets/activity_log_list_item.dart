import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:activity_log/domain/entities/activity_log_entity.dart';
import 'package:activity_log/view_models/activity_log_selection_cubit/activity_log_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:date_time_converter/extensions/time_ago_extension.dart';

class ActivityLogListItem extends StatelessWidget {
  const ActivityLogListItem({super.key, required this.activityLog});

  final ActivityLogEntity activityLog;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0.2,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListTile(
          onTap: () => context
              .read<ActivityLogSelectionCubit>()
              .selectActivityLog(activityLogEntity: activityLog),
          title: Text(
            activityLog.action ?? 'Action',
            style: AppTextStyles.titleSmall,
          ),
          subtitle: Text(
            activityLog.entityType ?? 'Entity Type',
            style: AppTextStyles.subtitle,
          ),
          trailing: Text(
            activityLog.createdAt?.toTimeAgo ?? '',
            style: AppTextStyles.caption,
          ),
        ),
      ),
    );
  }
}
