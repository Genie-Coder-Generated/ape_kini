import 'package:activity_log/applications/data/models/activity_log_delete_data.dart';
import 'package:activity_log/applications/data/models/activity_log_form_data.dart';
import 'package:activity_log/domain/entities/activity_log_entity.dart';

import 'i_builder/i_activity_log_data_builder.dart';

class ActivityLogDataBuilder implements IActivityLogDataBuilder {
  const ActivityLogDataBuilder();

  @override
  ActivityLogFormData? buildFormData({
    required ActivityLogEntity? activityLogEntity,
  }) {
    if (activityLogEntity == null) {
      return null;
    }

    return ActivityLogFormData(
      activityLogEntity: activityLogEntity,
    );
  }

  @override
  ActivityLogDeleteData? buildDeleteData({
    required String? activityLogId,
  }) {
    if (activityLogId == null) {
      return null;
    }

    return ActivityLogDeleteData(
      activityLogId: activityLogId,
    );
  }
}
