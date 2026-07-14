class BatchFireStorePathConst {
  static String batchCollection({
    required String shopId,
    required String productId,
  }) =>
      'shops/$shopId/products/$productId/batches';

  static String batchById(
          {required String shopId,
          required String productId,
          required String batchId}) =>
      '${batchCollection(
        shopId: shopId,
        productId: productId,
      )}/$batchId';
}
