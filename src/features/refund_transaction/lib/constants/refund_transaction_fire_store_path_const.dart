class RefundTransactionFireStorePathConst {
  static String refundTransactionCollection({
    required String shopId,
    required String branchId,
  }) =>
      'shops/$shopId/branches/$branchId/refund_transactions';

  static String refundTransactionById(
          {required String shopId,
          required String branchId,
          required String refundTransactionId}) =>
      '${refundTransactionCollection(
        shopId: shopId,
        branchId: branchId,
      )}/$refundTransactionId';
}
