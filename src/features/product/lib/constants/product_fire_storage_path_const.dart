class ProductFireStoragePathConst {
  static String productCollection({
    required String shopId,
  }) =>
      'shops/$shopId/products';

  static String productById(
          {required String shopId, required String productId}) =>
      'shops/$shopId/products/$productId';
}
