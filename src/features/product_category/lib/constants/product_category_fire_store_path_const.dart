class ProductCategoryFireStorePathConst {
  static String productCategoryCollection({
    required String shopCategoryId,
  }) =>
      'shop_categories/$shopCategoryId/product_categories';

  static String productCategoryById(
          {required String shopCategoryId,
          required String productCategoryId}) =>
      '${productCategoryCollection(
        shopCategoryId: shopCategoryId,
      )}/$productCategoryId';
}
