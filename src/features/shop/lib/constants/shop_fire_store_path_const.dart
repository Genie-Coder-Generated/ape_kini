class ShopFireStorePathConst {
  static String shopCollection = 'shops';

  static String shopById({required String shopId}) => '$shopCollection/$shopId';
}
