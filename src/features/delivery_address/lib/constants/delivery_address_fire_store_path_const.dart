class DeliveryAddressFireStorePathConst {
  static String deliveryAddressCollection({
    required String userId,
  }) =>
      'users/$userId/delivery_addresses';

  static String deliveryAddressById(
          {required String userId, required String deliveryAddressId}) =>
      '${deliveryAddressCollection(
        userId: userId,
      )}/$deliveryAddressId';
}
