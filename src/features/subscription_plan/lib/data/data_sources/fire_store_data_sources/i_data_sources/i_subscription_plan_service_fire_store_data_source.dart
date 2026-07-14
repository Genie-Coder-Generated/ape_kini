import 'package:subscription_plan/data/models/subscription_plan_model.dart';
import 'package:subscription_plan/domain/entities/subscription_plan_entity.dart';

abstract class ISubscriptionPlanServiceFireStoreDataSource {
  Future<String?> saveSubscriptionPlan({
    required SubscriptionPlanModel subscriptionPlan,
  });

  Future<bool> updateSubscriptionPlan({
    required SubscriptionPlanModel subscriptionPlan,
  });

  Future<bool> deleteSubscriptionPlan({
    required String subscriptionPlanId,
  });

  Future<SubscriptionPlanEntity?> getSubscriptionPlan({
    required String subscriptionPlanId,
  });

  Future<List<SubscriptionPlanEntity>?> getAllSubscriptionPlans();
}
