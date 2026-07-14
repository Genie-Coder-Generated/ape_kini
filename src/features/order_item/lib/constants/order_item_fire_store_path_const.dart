class OrderItemFireStorePathConst {
  static String orderItemCollection({
    required String shopId,
    required String branchId,
    required String orderId,
  }) =>
      'shops/$shopId/branches/$branchId/orders/$orderId/order_items';

  static String orderItemById(
          {required String shopId,
          required String branchId,
          required String orderId,
          required String orderItemId}) =>
      '${orderItemCollection(
        shopId: shopId,
        branchId: branchId,
        orderId: orderId,
      )}/$orderItemId';
}
