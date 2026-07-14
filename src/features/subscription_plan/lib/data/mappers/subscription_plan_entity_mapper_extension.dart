import 'package:subscription_plan/data/models/subscription_plan_model.dart';
import 'package:subscription_plan/domain/entities/subscription_plan_entity.dart';

extension SubscriptionPlanModelToEntity on SubscriptionPlanModel {
  SubscriptionPlanEntity toEntity() {
    return SubscriptionPlanEntity(
        forSellers: forSellers,
        id: id,
        name: name,
        displayName: displayName,
        description: description,
        price: price,
        currency: currency,
        durationDays: durationDays,
        trialDays: trialDays,
        planFeatures: planFeatures,
        billingCycle: billingCycle,
        isActive: isActive,
        sortOrder: sortOrder);
  }
}

extension SubscriptionPlanEntityToModel on SubscriptionPlanEntity {
  SubscriptionPlanModel toModel() {
    return SubscriptionPlanModel(
        forSellers: forSellers,
        id: id,
        name: name,
        displayName: displayName,
        description: description,
        price: price,
        currency: currency,
        durationDays: durationDays,
        trialDays: trialDays,
        planFeatures: planFeatures,
        billingCycle: billingCycle,
        isActive: isActive,
        sortOrder: sortOrder);
  }
}
