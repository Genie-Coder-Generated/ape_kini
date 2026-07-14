// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_subscription_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CurrentSubscriptionEntity _$CurrentSubscriptionEntityFromJson(
  Map<String, dynamic> json,
) =>
    CurrentSubscriptionEntity(
      startAt: json['startAt'] as DateTime?,
      endAt: json['endAt'] as DateTime?,
      graceEndAt: json['graceEndAt'] as DateTime?,
      planFeatures: json['planFeatures'] == null
          ? null
          : PlanFeaturesEntity.fromJson(
              json['planFeatures'] as Map<String, dynamic>,
            ),
      subscriptionSource: json['subscriptionSource'] as SubscriptionSource?,
      subscriptionStatus: json['subscriptionStatus'] as SubscriptionStatus?,
      planId: json['planId'] as String?,
      planName: json['planName'] as String?,
      autoRenew: json['autoRenew'] as bool?,
    );

Map<String, dynamic> _$CurrentSubscriptionEntityToJson(
  CurrentSubscriptionEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('startAt', instance.startAt);

  writeNotNull('endAt', instance.endAt);

  writeNotNull('graceEndAt', instance.graceEndAt);

  writeNotNull('planFeatures', instance.planFeatures);

  writeNotNull('subscriptionSource', instance.subscriptionSource);

  writeNotNull('subscriptionStatus', instance.subscriptionStatus);

  writeNotNull('planId', instance.planId);

  writeNotNull('planName', instance.planName);

  writeNotNull('autoRenew', instance.autoRenew);

  return val;
}
