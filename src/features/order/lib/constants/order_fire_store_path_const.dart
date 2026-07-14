class OrderFireStorePathConst {
  static String orderCollection({
    required String shopId,
    required String branchId,
  }) =>
      'shops/$shopId/branches/$branchId/orders';

  static String orderById(
          {required String shopId,
          required String branchId,
          required String orderId}) =>
      '${orderCollection(
        shopId: shopId,
        branchId: branchId,
      )}/$orderId';
}
