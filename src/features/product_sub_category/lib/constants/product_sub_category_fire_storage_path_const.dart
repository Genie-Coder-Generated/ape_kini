class ProductSubCategoryFireStoragePathConst {
  static String productSubCategoryCollection({
    required String shopCategoryId,
    required String productCategoryId,
  }) =>
      'shop_categories/$shopCategoryId/product_categories/$productCategoryId/productSubCategories';

  static String productSubCategoryById(
          {required String shopCategoryId,
          required String productCategoryId,
          required String productSubCategoryId}) =>
      'shop_categories/$shopCategoryId/product_categories/$productCategoryId/productSubCategories/$productSubCategoryId';
}
