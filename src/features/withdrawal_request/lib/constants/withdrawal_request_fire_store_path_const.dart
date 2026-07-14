class WithdrawalRequestFireStorePathConst {
  static String withdrawalRequestCollection = 'withdrawal_requests';

  static String withdrawalRequestById({required String withdrawalRequestId}) =>
      '$withdrawalRequestCollection/$withdrawalRequestId';
}
