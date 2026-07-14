import 'package:activity_log/applications/data/models/activity_log_delete_data.dart';
import 'package:activity_log/applications/data/models/activity_log_form_data.dart';
import 'package:activity_log/domain/entities/activity_log_entity.dart';

abstract class IActivityLogDataBuilder {
  /// Builds form data for saving or updating
  ActivityLogFormData? buildFormData({
    required ActivityLogEntity? activityLogEntity,
  });

  /// Builds delete request data
  ActivityLogDeleteData? buildDeleteData({
    required String? activityLogId,
  });
}
