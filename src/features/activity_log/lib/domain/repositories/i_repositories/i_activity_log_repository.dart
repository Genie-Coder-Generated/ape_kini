import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:activity_log/applications/data/models/activity_log_form_data.dart';
import 'package:activity_log/applications/data/models/activity_log_delete_data.dart';
import 'package:activity_log/applications/data/models/activity_log_list_query.dart';
import 'package:activity_log/applications/data/models/activity_log_query.dart';

import '../../entities/activity_log_entity.dart';

abstract class IActivityLogRepository {
  Future<Either<IFailure, String>> saveActivityLog(
      ActivityLogFormData activityLogFormData);
  Future<Either<IFailure, bool>> updateActivityLog(
      ActivityLogFormData activityLogFormData);
  Future<Either<IFailure, bool>> deleteActivityLog(
      ActivityLogDeleteData activityLogDeleteData);
  Future<Either<IFailure, ActivityLogEntity>> getActivityLog(
      ActivityLogQuery activityLogQuery);

  Option<Stream<List<ActivityLogEntity>>> getStreamAllActivityLogs(
      ActivityLogListQuery activityLogListQuery);
}
