class SubscriptionPlanFireStorePathConst {
  static String subscriptionPlanCollection = 'subscription_plans';

  static String subscriptionPlanById({required String subscriptionPlanId}) =>
      '$subscriptionPlanCollection/$subscriptionPlanId';
}
