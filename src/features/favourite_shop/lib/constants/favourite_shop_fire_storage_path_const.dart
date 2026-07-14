class FavouriteShopFireStoragePathConst {
  static String favouriteShopCollection({
    required String userId,
  }) =>
      'users/$userId/favourite_shops';

  static String favouriteShopById(
          {required String userId, required String favouriteShopId}) =>
      'users/$userId/favourite_shops/$favouriteShopId';
}
