class ShopCategoryFireStoragePathConst {
  static String shopCategoryCollection = 'shop_categories';

  static String shopCategoryById({required String shopCategoryId}) =>
      '$shopCategoryCollection/$shopCategoryId';
}
