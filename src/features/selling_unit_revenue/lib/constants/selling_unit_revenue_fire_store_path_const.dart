class SellingUnitRevenueFireStorePathConst {
  static String sellingUnitRevenueCollection({
    required String shopId,
    required String productId,
  }) =>
      'shops/$shopId/products/$productId/selling_unit_revenues';

  static String sellingUnitRevenueById(
          {required String shopId,
          required String productId,
          required String sellingUnitRevenueId}) =>
      '${sellingUnitRevenueCollection(
        shopId: shopId,
        productId: productId,
      )}/$sellingUnitRevenueId';
}
