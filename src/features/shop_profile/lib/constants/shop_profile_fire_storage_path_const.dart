class ShopProfileFireStoragePathConst {
  static String shopProfileCollection = 'shop_profiles';

  static String shopProfileById({required String shopProfileId}) =>
      '$shopProfileCollection/$shopProfileId';
}
