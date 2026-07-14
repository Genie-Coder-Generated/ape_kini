// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_plan_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubscriptionPlanEntity _$SubscriptionPlanEntityFromJson(
  Map<String, dynamic> json,
) =>
    SubscriptionPlanEntity(
      forSellers: json['forSellers'] as List<SellerType>?,
      id: json['id'] as String?,
      name: json['name'] as String?,
      displayName: json['displayName'] as String?,
      description: json['description'] as String?,
      price: json['price'] as double?,
      currency: json['currency'] as String?,
      durationDays: json['durationDays'] as int?,
      trialDays: json['trialDays'] as int?,
      planFeatures: json['planFeatures'] == null
          ? null
          : PlanFeaturesEntity.fromJson(
              json['planFeatures'] as Map<String, dynamic>,
            ),
      billingCycle: json['billingCycle'] as BillingCycle?,
      isActive: json['isActive'] as bool?,
      sortOrder: json['sortOrder'] as int?,
    );

Map<String, dynamic> _$SubscriptionPlanEntityToJson(
  SubscriptionPlanEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('forSellers', instance.forSellers);

  writeNotNull('id', instance.id);

  writeNotNull('name', instance.name);

  writeNotNull('displayName', instance.displayName);

  writeNotNull('description', instance.description);

  writeNotNull('price', instance.price);

  writeNotNull('currency', instance.currency);

  writeNotNull('durationDays', instance.durationDays);

  writeNotNull('trialDays', instance.trialDays);

  writeNotNull('planFeatures', instance.planFeatures);

  writeNotNull('billingCycle', instance.billingCycle);

  writeNotNull('isActive', instance.isActive);

  writeNotNull('sortOrder', instance.sortOrder);

  return val;
}
