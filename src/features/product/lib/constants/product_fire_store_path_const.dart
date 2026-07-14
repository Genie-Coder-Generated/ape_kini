class ProductFireStorePathConst {
  static String productCollection({
    required String shopId,
  }) =>
      'shops/$shopId/products';

  static String productById(
          {required String shopId, required String productId}) =>
      '${productCollection(
        shopId: shopId,
      )}/$productId';
}
