class CustomerFireStorePathConst {
  static String customerCollection({
    required String shopId,
  }) =>
      'shops/$shopId/customers';

  static String customerById(
          {required String shopId, required String customerId}) =>
      '${customerCollection(
        shopId: shopId,
      )}/$customerId';
}
