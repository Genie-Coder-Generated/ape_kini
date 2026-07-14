import 'package:subscription/data/enums/subscription_status.dart';

import 'package:shop/data/enums/lock_reason.dart';

import 'package:subscription/data/enums/subscription_source.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:subscription/subscription.dart';

import 'package:subscription_plan/domain/entities/plan_features_entity.dart';

// Auto generate Subscription entity from json and to json
part 'subscription_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SubscriptionEntity extends Equatable {
  // todo! create your required fields

  final String? planId;

  final String? paymentId;

  final String? id;

  final String? planName;

  final String? currency;

  @JsonKey(defaultValue: 0)
  final int? amountPaid;

  @JsonKey(defaultValue: true)
  final bool? autoRenew;

  final DateTime? startAt;

  final DateTime? endAt;

  final DateTime? graceEndAt;

  final DateTime? cancelledAt;

  final DateTime? createdAt;

  final PlanFeaturesEntity? featuresSnapshot;

  final SubscriptionStatus? subscriptionStatus;

  final LockReason? lockReason;

  final SubscriptionSource? subscriptionSource;

  const SubscriptionEntity({
    this.planId,
    this.paymentId,
    this.id,
    this.planName,
    this.currency,
    this.amountPaid,
    this.autoRenew,
    this.startAt,
    this.endAt,
    this.graceEndAt,
    this.cancelledAt,
    this.createdAt,
    this.featuresSnapshot,
    this.subscriptionStatus,
    this.lockReason,
    this.subscriptionSource,
  });

  SubscriptionEntity copyWith({
    String? planId,
    String? paymentId,
    String? id,
    String? planName,
    String? currency,
    int? amountPaid,
    bool? autoRenew,
    DateTime? startAt,
    DateTime? endAt,
    DateTime? graceEndAt,
    DateTime? cancelledAt,
    DateTime? createdAt,
    PlanFeaturesEntity? featuresSnapshot,
    SubscriptionStatus? subscriptionStatus,
    LockReason? lockReason,
    SubscriptionSource? subscriptionSource,
  }) {
    return SubscriptionEntity(
      planId: planId ?? this.planId,
      paymentId: paymentId ?? this.paymentId,
      id: id ?? this.id,
      planName: planName ?? this.planName,
      currency: currency ?? this.currency,
      amountPaid: amountPaid ?? this.amountPaid,
      autoRenew: autoRenew ?? this.autoRenew,
      startAt: startAt ?? this.startAt,
      endAt: endAt ?? this.endAt,
      graceEndAt: graceEndAt ?? this.graceEndAt,
      cancelledAt: cancelledAt ?? this.cancelledAt,
      createdAt: createdAt ?? this.createdAt,
      featuresSnapshot: featuresSnapshot ?? this.featuresSnapshot,
      subscriptionStatus: subscriptionStatus ?? this.subscriptionStatus,
      lockReason: lockReason ?? this.lockReason,
      subscriptionSource: subscriptionSource ?? this.subscriptionSource,
    );
  }

  factory SubscriptionEntity.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionEntityFromJson(json);

  Map<String, dynamic> toJson() => _$SubscriptionEntityToJson(this);

  @override
  List<Object?> get props => [
        planId,
        paymentId,
        id,
        planName,
        currency,
        amountPaid,
        autoRenew,
        startAt,
        endAt,
        graceEndAt,
        cancelledAt,
        createdAt,
        featuresSnapshot,
        subscriptionStatus,
        lockReason,
        subscriptionSource,
      ];
}
