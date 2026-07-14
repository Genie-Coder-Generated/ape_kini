class RevenueFireStorePathConst {
  static String revenueCollection({
    required String shopId,
    required String branchId,
  }) =>
      'shops/$shopId/branches/$branchId/revenues';

  static String revenueById(
          {required String shopId,
          required String branchId,
          required String revenueId}) =>
      '${revenueCollection(
        shopId: shopId,
        branchId: branchId,
      )}/$revenueId';
}
