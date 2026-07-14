class DueFireStorePathConst {
  static String dueCollection({
    required String shopId,
    required String customerId,
  }) =>
      'shops/$shopId/customers/$customerId/dues';

  static String dueById(
          {required String shopId,
          required String customerId,
          required String dueId}) =>
      '${dueCollection(
        shopId: shopId,
        customerId: customerId,
      )}/$dueId';
}
