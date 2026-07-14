import 'package:json_annotation/json_annotation.dart';
import 'package:subscription_plan/domain/entities/plan_features_entity.dart';
// import 'package:subscription_plan/subscription_plan.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate SubscriptionPlan entity from json and to json
part 'plan_features_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class PlanFeaturesModel extends PlanFeaturesEntity {
  const PlanFeaturesModel({
    super.maxProducts,
    super.maxStaff,
    super.maxOrders,
    super.storageGB,
    super.analyticsEnabled,
    super.prioritySupport,
    super.customDomain,
  });

  factory PlanFeaturesModel.fromJson(Map<String, dynamic> json) =>
      _$PlanFeaturesModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$PlanFeaturesModelToJson(this);
}
