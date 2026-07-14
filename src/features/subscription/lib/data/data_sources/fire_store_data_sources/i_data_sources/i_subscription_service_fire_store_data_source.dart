import 'package:subscription/data/models/subscription_model.dart';
import 'package:subscription/domain/entities/subscription_entity.dart';

abstract class ISubscriptionServiceFireStoreDataSource {
  Future<String?> saveSubscription({
    required SubscriptionModel subscription,
    required String shopId,
  });

  Future<bool> updateSubscription({
    required SubscriptionModel subscription,
    required String shopId,
  });

  Future<bool> deleteSubscription({
    required String subscriptionId,
    required String shopId,
  });

  Future<SubscriptionEntity?> getSubscription({
    required String subscriptionId,
    required String shopId,
  });

  Future<List<SubscriptionEntity>?> getAllSubscriptions({
    required String shopId,
  });
}
