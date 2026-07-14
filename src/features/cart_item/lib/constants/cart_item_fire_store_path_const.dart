class CartItemFireStorePathConst {
  static String cartItemCollection({
    required String userId,
    required String shopId,
  }) =>
      'users/$userId/carts/$shopId/cart_items';

  static String cartItemById(
          {required String userId,
          required String shopId,
          required String cartItemId}) =>
      '${cartItemCollection(
        userId: userId,
        shopId: shopId,
      )}/$cartItemId';
}
