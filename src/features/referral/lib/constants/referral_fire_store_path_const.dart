class ReferralFireStorePathConst {
  static String referralCollection({
    required String userId,
  }) =>
      'users/$userId/referrals';

  static String referralById(
          {required String userId, required String referralId}) =>
      '${referralCollection(
        userId: userId,
      )}/$referralId';
}
