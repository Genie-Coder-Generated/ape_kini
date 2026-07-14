import 'package:subscription/data/enums/subscription_source.dart';

import 'package:subscription/data/enums/subscription_status.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:subscription/domain/entities/current_subscription_entity.dart';
// import 'package:subscription/subscription.dart';

import 'package:subscription_plan/domain/entities/plan_features_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Subscription entity from json and to json
part 'current_subscription_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class CurrentSubscriptionModel extends CurrentSubscriptionEntity {
  const CurrentSubscriptionModel({
    super.startAt,
    super.endAt,
    super.graceEndAt,
    super.planFeatures,
    super.subscriptionSource,
    super.subscriptionStatus,
    super.planId,
    super.planName,
    super.autoRenew,
  });

  factory CurrentSubscriptionModel.fromJson(Map<String, dynamic> json) =>
      _$CurrentSubscriptionModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$CurrentSubscriptionModelToJson(this);
}
