class PaymentTransactionFireStorePathConst {
  static String paymentTransactionCollection({
    required String paymentId,
  }) =>
      'payments/$paymentId/payment_transactions';

  static String paymentTransactionById(
          {required String paymentId, required String paymentTransactionId}) =>
      '${paymentTransactionCollection(
        paymentId: paymentId,
      )}/$paymentTransactionId';
}
