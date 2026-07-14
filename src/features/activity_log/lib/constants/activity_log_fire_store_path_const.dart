class ActivityLogFireStorePathConst {
  static String activityLogCollection = 'activity_logs';

  static String activityLogById({required String activityLogId}) =>
      '$activityLogCollection/$activityLogId';
}
