class SalaryFireStorePathConst {
  static String salaryCollection({
    required String shopId,
    required String staffId,
  }) =>
      'shops/$shopId/staffs/$staffId/salaries';

  static String salaryById(
          {required String shopId,
          required String staffId,
          required String salaryId}) =>
      '${salaryCollection(
        shopId: shopId,
        staffId: staffId,
      )}/$salaryId';
}
