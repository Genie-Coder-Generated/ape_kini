import 'package:subscription/data/models/subscription_model.dart';
import 'package:subscription/domain/entities/subscription_entity.dart';

extension SubscriptionModelToEntity on SubscriptionModel {
  SubscriptionEntity toEntity() {
    return SubscriptionEntity(
        planId: planId,
        paymentId: paymentId,
        id: id,
        planName: planName,
        currency: currency,
        amountPaid: amountPaid,
        autoRenew: autoRenew,
        startAt: startAt,
        endAt: endAt,
        graceEndAt: graceEndAt,
        cancelledAt: cancelledAt,
        createdAt: createdAt,
        featuresSnapshot: featuresSnapshot,
        subscriptionStatus: subscriptionStatus,
        lockReason: lockReason,
        subscriptionSource: subscriptionSource);
  }
}

extension SubscriptionEntityToModel on SubscriptionEntity {
  SubscriptionModel toModel() {
    return SubscriptionModel(
        planId: planId,
        paymentId: paymentId,
        id: id,
        planName: planName,
        currency: currency,
        amountPaid: amountPaid,
        autoRenew: autoRenew,
        startAt: startAt,
        endAt: endAt,
        graceEndAt: graceEndAt,
        cancelledAt: cancelledAt,
        createdAt: createdAt,
        featuresSnapshot: featuresSnapshot,
        subscriptionStatus: subscriptionStatus,
        lockReason: lockReason,
        subscriptionSource: subscriptionSource);
  }
}
