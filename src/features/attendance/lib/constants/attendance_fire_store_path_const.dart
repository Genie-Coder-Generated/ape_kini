class AttendanceFireStorePathConst {
  static String attendanceCollection({
    required String shopId,
    required String userId,
  }) =>
      'shops/$shopId/staffs/$userId/attendances';

  static String attendanceById(
          {required String shopId,
          required String userId,
          required String attendanceId}) =>
      '${attendanceCollection(
        shopId: shopId,
        userId: userId,
      )}/$attendanceId';
}
