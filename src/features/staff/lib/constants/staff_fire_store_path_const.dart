class StaffFireStorePathConst {
  static String staffCollection({
    required String shopId,
  }) =>
      'shops/$shopId/staffs';

  static String staffById({required String shopId, required String staffId}) =>
      '${staffCollection(
        shopId: shopId,
      )}/$staffId';
}
