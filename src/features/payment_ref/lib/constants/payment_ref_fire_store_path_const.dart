class PaymentRefFireStorePathConst {
  static String paymentRefCollection({
    required String shopId,
  }) =>
      'shops/$shopId/payment_refs';

  static String paymentRefById(
          {required String shopId, required String paymentRefId}) =>
      '${paymentRefCollection(
        shopId: shopId,
      )}/$paymentRefId';
}
