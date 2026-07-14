class SubscriptionFireStorePathConst {
  static String subscriptionCollection({
    required String shopId,
  }) =>
      'shops/$shopId/subscriptions';

  static String subscriptionById(
          {required String shopId, required String subscriptionId}) =>
      '${subscriptionCollection(
        shopId: shopId,
      )}/$subscriptionId';
}
