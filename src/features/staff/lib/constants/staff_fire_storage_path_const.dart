class StaffFireStoragePathConst {
  static String staffCollection({
    required String shopId,
  }) =>
      'shops/$shopId/staffs';

  static String staffById({required String shopId, required String staffId}) =>
      'shops/$shopId/staffs/$staffId';
}
