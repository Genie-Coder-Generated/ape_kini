class DueFireStoragePathConst {
  static String dueCollection({
    required String shopId,
    required String customerId,
  }) =>
      'shops/$shopId/customers/$customerId/dues';

  static String dueById(
          {required String shopId,
          required String customerId,
          required String dueId}) =>
      'shops/$shopId/customers/$customerId/dues/$dueId';
}
