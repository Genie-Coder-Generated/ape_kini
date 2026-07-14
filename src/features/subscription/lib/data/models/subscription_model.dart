import 'package:subscription/data/enums/subscription_status.dart';

import 'package:shop/data/enums/lock_reason.dart';

import 'package:subscription/data/enums/subscription_source.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:subscription/domain/entities/subscription_entity.dart';
// import 'package:subscription/subscription.dart';

import 'package:subscription_plan/domain/entities/plan_features_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Subscription entity from json and to json
part 'subscription_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SubscriptionModel extends SubscriptionEntity {
  const SubscriptionModel({
    super.planId,
    super.paymentId,
    super.id,
    super.planName,
    super.currency,
    super.amountPaid,
    super.autoRenew,
    super.startAt,
    super.endAt,
    super.graceEndAt,
    super.cancelledAt,
    super.createdAt,
    super.featuresSnapshot,
    super.subscriptionStatus,
    super.lockReason,
    super.subscriptionSource,
  });

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SubscriptionModelToJson(this);
}
