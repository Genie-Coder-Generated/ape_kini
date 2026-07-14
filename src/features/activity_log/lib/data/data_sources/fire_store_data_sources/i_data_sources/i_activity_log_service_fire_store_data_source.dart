import 'package:activity_log/data/models/activity_log_model.dart';
import 'package:activity_log/domain/entities/activity_log_entity.dart';

abstract class IActivityLogServiceFireStoreDataSource {
  Future<String?> saveActivityLog({
    required ActivityLogModel activityLog,
  });

  Future<bool> updateActivityLog({
    required ActivityLogModel activityLog,
  });

  Future<bool> deleteActivityLog({
    required String activityLogId,
  });

  Future<ActivityLogEntity?> getActivityLog({
    required String activityLogId,
  });

  Stream<List<ActivityLogEntity>>? getStreamAllActivityLogs();
}
