class ReviewFireStorePathConst {
  static String reviewCollection({
    required String shopId,
    required String productId,
  }) =>
      'shops/$shopId/products/$productId/reviews';

  static String reviewById(
          {required String shopId,
          required String productId,
          required String reviewId}) =>
      '${reviewCollection(
        shopId: shopId,
        productId: productId,
      )}/$reviewId';
}
