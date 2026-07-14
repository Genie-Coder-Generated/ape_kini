class RePaymentFireStoragePathConst {
  static String rePaymentCollection({
    required String shopId,
    required String customerId,
  }) =>
      'shops/$shopId/customers/$customerId/re_payments';

  static String rePaymentById(
          {required String shopId,
          required String customerId,
          required String rePaymentId}) =>
      'shops/$shopId/customers/$customerId/re_payments/$rePaymentId';
}
