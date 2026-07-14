class WishlistFireStorePathConst {
  static String wishlistCollection({
    required String userId,
  }) =>
      'users/$userId/wishlists';

  static String wishlistById(
          {required String userId, required String wishlistId}) =>
      '${wishlistCollection(
        userId: userId,
      )}/$wishlistId';
}
