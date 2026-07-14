import 'package:shop/data/enums/seller_type.dart';

import 'package:subscription_plan/data/enums/billing_cycle.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:subscription_plan/domain/entities/subscription_plan_entity.dart';
// import 'package:subscription_plan/subscription_plan.dart';

import 'package:subscription_plan/domain/entities/plan_features_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate SubscriptionPlan entity from json and to json
part 'subscription_plan_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SubscriptionPlanModel extends SubscriptionPlanEntity {
  const SubscriptionPlanModel({
    super.forSellers,
    super.id,
    super.name,
    super.displayName,
    super.description,
    super.price,
    super.currency,
    super.durationDays,
    super.trialDays,
    super.planFeatures,
    super.billingCycle,
    super.isActive,
    super.sortOrder,
  });

  factory SubscriptionPlanModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionPlanModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SubscriptionPlanModelToJson(this);
}
