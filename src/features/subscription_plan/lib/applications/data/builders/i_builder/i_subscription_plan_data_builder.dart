import 'package:subscription_plan/applications/data/models/subscription_plan_delete_data.dart';
import 'package:subscription_plan/applications/data/models/subscription_plan_form_data.dart';
import 'package:subscription_plan/domain/entities/subscription_plan_entity.dart';

abstract class ISubscriptionPlanDataBuilder {
  /// Builds form data for saving or updating
  SubscriptionPlanFormData? buildFormData({
    required SubscriptionPlanEntity? subscriptionPlanEntity,
  });

  /// Builds delete request data
  SubscriptionPlanDeleteData? buildDeleteData({
    required String? subscriptionPlanId,
  });
}
