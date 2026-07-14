import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:activity_log/domain/entities/activity_log_entity.dart';
import 'package:activity_log/view_models/activity_log_selection_cubit/activity_log_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:date_time_converter/extensions/time_ago_extension.dart';

class ActivityLogDetailsListItem extends StatelessWidget {
  const ActivityLogDetailsListItem({
    super.key,
    required this.activityLog,
  });

  final ActivityLogEntity activityLog;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<ActivityLogSelectionCubit>()
          .selectActivityLog(activityLogEntity: activityLog),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      activityLog.action ?? 'Action',
                      style: AppTextStyles.titleSmall,
                    ),
                    Text(
                      activityLog.entityType ?? 'Entity Type',
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),
              Text(
                activityLog.createdAt?.toTimeAgo ?? '',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
