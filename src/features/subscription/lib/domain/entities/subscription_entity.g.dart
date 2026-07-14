// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubscriptionEntity _$SubscriptionEntityFromJson(
  Map<String, dynamic> json,
) =>
    SubscriptionEntity(
      planId: json['planId'] as String?,
      paymentId: json['paymentId'] as String?,
      id: json['id'] as String?,
      planName: json['planName'] as String?,
      currency: json['currency'] as String?,
      amountPaid: json['amountPaid'] as int?,
      autoRenew: json['autoRenew'] as bool?,
      startAt: json['startAt'] as DateTime?,
      endAt: json['endAt'] as DateTime?,
      graceEndAt: json['graceEndAt'] as DateTime?,
      cancelledAt: json['cancelledAt'] as DateTime?,
      createdAt: json['createdAt'] as DateTime?,
      featuresSnapshot: json['featuresSnapshot'] == null
          ? null
          : PlanFeaturesEntity.fromJson(
              json['featuresSnapshot'] as Map<String, dynamic>,
            ),
      subscriptionStatus: json['subscriptionStatus'] as SubscriptionStatus?,
      lockReason: json['lockReason'] as LockReason?,
      subscriptionSource: json['subscriptionSource'] as SubscriptionSource?,
    );

Map<String, dynamic> _$SubscriptionEntityToJson(
  SubscriptionEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('planId', instance.planId);

  writeNotNull('paymentId', instance.paymentId);

  writeNotNull('id', instance.id);

  writeNotNull('planName', instance.planName);

  writeNotNull('currency', instance.currency);

  writeNotNull('amountPaid', instance.amountPaid);

  writeNotNull('autoRenew', instance.autoRenew);

  writeNotNull('startAt', instance.startAt);

  writeNotNull('endAt', instance.endAt);

  writeNotNull('graceEndAt', instance.graceEndAt);

  writeNotNull('cancelledAt', instance.cancelledAt);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('featuresSnapshot', instance.featuresSnapshot);

  writeNotNull('subscriptionStatus', instance.subscriptionStatus);

  writeNotNull('lockReason', instance.lockReason);

  writeNotNull('subscriptionSource', instance.subscriptionSource);

  return val;
}
