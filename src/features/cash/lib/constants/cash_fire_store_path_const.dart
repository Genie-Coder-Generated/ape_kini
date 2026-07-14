class CashFireStorePathConst {
  static String cashCollection({
    required String shopId,
    required String branchId,
  }) =>
      'shops/$shopId/branches/$branchId/cashes';

  static String cashById(
          {required String shopId,
          required String branchId,
          required String cashId}) =>
      '${cashCollection(
        shopId: shopId,
        branchId: branchId,
      )}/$cashId';
}
