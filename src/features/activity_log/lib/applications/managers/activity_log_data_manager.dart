import 'package:activity_log/applications/data/models/activity_log_delete_data.dart';
import 'package:activity_log/applications/data/models/activity_log_form_data.dart';
import 'package:activity_log/constants/activity_log_txt_const.dart';
import 'package:activity_log/domain/usecases/delete_activity_log.dart';
import 'package:activity_log/domain/usecases/save_activity_log.dart';
import 'package:activity_log/domain/usecases/update_activity_log.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class ActivityLogDataManager {
  final SaveActivityLog saveActivityLog;
  final UpdateActivityLog updateActivityLog;
  final DeleteActivityLog deleteActivityLog;

  ActivityLogDataManager({
    required this.saveActivityLog,
    required this.updateActivityLog,
    required this.deleteActivityLog,
  });

  Future<String?> saveActivityLogInfo({
    required ActivityLogFormData activityLogFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveActivityLog(
      activityLogFormData,
    );

    return eitherResponse.handleReport(
      successMsg: ActivityLogTxtConst.activityLogSavedSuccessfully,
    );
  }

  Future<void> updateActivityLogInfo({
    required ActivityLogFormData activityLogFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateActivityLog(
      activityLogFormData,
    );

    eitherResponse.handleReport(
      successMsg: ActivityLogTxtConst.activityLogUpdatedSuccessfully,
    );
  }

  Future<void> deleteActivityLogInfo({
    required ActivityLogDeleteData activityLogDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteActivityLog(
      activityLogDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: ActivityLogTxtConst.activityLogDeletedSuccessfully,
    );
  }
}
