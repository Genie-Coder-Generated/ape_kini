class SellTransactionFireStorePathConst {
  static String sellTransactionCollection({
    required String shopId,
    required String branchId,
  }) =>
      'shops/$shopId/branches/$branchId/sell_transactions';

  static String sellTransactionById(
          {required String shopId,
          required String branchId,
          required String sellTransactionId}) =>
      '${sellTransactionCollection(
        shopId: shopId,
        branchId: branchId,
      )}/$sellTransactionId';
}
