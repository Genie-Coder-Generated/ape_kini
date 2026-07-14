import 'package:subscription_plan/applications/data/models/subscription_plan_delete_data.dart';
import 'package:subscription_plan/applications/data/models/subscription_plan_form_data.dart';
import 'package:subscription_plan/domain/entities/subscription_plan_entity.dart';

import 'i_builder/i_subscription_plan_data_builder.dart';

class SubscriptionPlanDataBuilder implements ISubscriptionPlanDataBuilder {
  const SubscriptionPlanDataBuilder();

  @override
  SubscriptionPlanFormData? buildFormData({
    required SubscriptionPlanEntity? subscriptionPlanEntity,
  }) {
    if (subscriptionPlanEntity == null) {
      return null;
    }

    return SubscriptionPlanFormData(
      subscriptionPlanEntity: subscriptionPlanEntity,
    );
  }

  @override
  SubscriptionPlanDeleteData? buildDeleteData({
    required String? subscriptionPlanId,
  }) {
    if (subscriptionPlanId == null) {
      return null;
    }

    return SubscriptionPlanDeleteData(
      subscriptionPlanId: subscriptionPlanId,
    );
  }
}
