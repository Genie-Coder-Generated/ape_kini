import 'package:subscription/data/enums/subscription_source.dart';

import 'package:subscription/data/enums/subscription_status.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:subscription/subscription.dart';

import 'package:subscription_plan/domain/entities/plan_features_entity.dart';

// Auto generate Subscription entity from json and to json
part 'current_subscription_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class CurrentSubscriptionEntity extends Equatable {
  // todo! create your required fields

  final DateTime? startAt;

  final DateTime? endAt;

  final DateTime? graceEndAt;

  final PlanFeaturesEntity? planFeatures;

  final SubscriptionSource? subscriptionSource;

  final SubscriptionStatus? subscriptionStatus;

  final String? planId;

  final String? planName;

  @JsonKey(defaultValue: true)
  final bool? autoRenew;

  const CurrentSubscriptionEntity({
    this.startAt,
    this.endAt,
    this.graceEndAt,
    this.planFeatures,
    this.subscriptionSource,
    this.subscriptionStatus,
    this.planId,
    this.planName,
    this.autoRenew,
  });

  CurrentSubscriptionEntity copyWith({
    DateTime? startAt,
    DateTime? endAt,
    DateTime? graceEndAt,
    PlanFeaturesEntity? planFeatures,
    SubscriptionSource? subscriptionSource,
    SubscriptionStatus? subscriptionStatus,
    String? planId,
    String? planName,
    bool? autoRenew,
  }) {
    return CurrentSubscriptionEntity(
      startAt: startAt ?? this.startAt,
      endAt: endAt ?? this.endAt,
      graceEndAt: graceEndAt ?? this.graceEndAt,
      planFeatures: planFeatures ?? this.planFeatures,
      subscriptionSource: subscriptionSource ?? this.subscriptionSource,
      subscriptionStatus: subscriptionStatus ?? this.subscriptionStatus,
      planId: planId ?? this.planId,
      planName: planName ?? this.planName,
      autoRenew: autoRenew ?? this.autoRenew,
    );
  }

  factory CurrentSubscriptionEntity.fromJson(Map<String, dynamic> json) =>
      _$CurrentSubscriptionEntityFromJson(json);

  Map<String, dynamic> toJson() => _$CurrentSubscriptionEntityToJson(this);

  @override
  List<Object?> get props => [
        startAt,
        endAt,
        graceEndAt,
        planFeatures,
        subscriptionSource,
        subscriptionStatus,
        planId,
        planName,
        autoRenew,
      ];
}
