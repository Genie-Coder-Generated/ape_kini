class ProductRevenueFireStorePathConst {
  static String productRevenueCollection({
    required String shopId,
    required String productId,
  }) =>
      'shops/$shopId/products/$productId/product_revenues';

  static String productRevenueById(
          {required String shopId,
          required String productId,
          required String productRevenueId}) =>
      '${productRevenueCollection(
        shopId: shopId,
        productId: productId,
      )}/$productRevenueId';
}
