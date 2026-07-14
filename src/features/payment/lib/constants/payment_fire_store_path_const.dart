class PaymentFireStorePathConst {
  static String paymentCollection = 'payments';

  static String paymentById({required String paymentId}) =>
      '$paymentCollection/$paymentId';
}
