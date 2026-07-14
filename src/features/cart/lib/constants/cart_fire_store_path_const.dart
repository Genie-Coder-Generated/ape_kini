class CartFireStorePathConst {
  static String cartCollection({
    required String userId,
  }) =>
      'users/$userId/carts';

  static String cartById({required String userId, required String cartId}) =>
      '${cartCollection(
        userId: userId,
      )}/$cartId';
}
