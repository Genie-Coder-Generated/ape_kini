import 'package:subscription/data/models/current_subscription_model.dart';
import 'package:subscription/domain/entities/current_subscription_entity.dart';

extension CurrentSubscriptionModelToEntity on CurrentSubscriptionModel {
  CurrentSubscriptionEntity toEntity() {
    return CurrentSubscriptionEntity(
        startAt: startAt,
        endAt: endAt,
        graceEndAt: graceEndAt,
        planFeatures: planFeatures,
        subscriptionSource: subscriptionSource,
        subscriptionStatus: subscriptionStatus,
        planId: planId,
        planName: planName,
        autoRenew: autoRenew);
  }
}

extension CurrentSubscriptionEntityToModel on CurrentSubscriptionEntity {
  CurrentSubscriptionModel toModel() {
    return CurrentSubscriptionModel(
        startAt: startAt,
        endAt: endAt,
        graceEndAt: graceEndAt,
        planFeatures: planFeatures,
        subscriptionSource: subscriptionSource,
        subscriptionStatus: subscriptionStatus,
        planId: planId,
        planName: planName,
        autoRenew: autoRenew);
  }
}
