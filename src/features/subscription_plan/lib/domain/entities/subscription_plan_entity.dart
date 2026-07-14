import 'package:shop/data/enums/seller_type.dart';

import 'package:subscription_plan/data/enums/billing_cycle.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:subscription_plan/subscription_plan.dart';

import 'package:subscription_plan/domain/entities/plan_features_entity.dart';

// Auto generate SubscriptionPlan entity from json and to json
part 'subscription_plan_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SubscriptionPlanEntity extends Equatable {
  // todo! create your required fields

  final List<SellerType>? forSellers;

  final String? id;

  final String? name;

  final String? displayName;

  final String? description;

  @JsonKey(defaultValue: 0)
  final double? price;

  final String? currency;

  @JsonKey(defaultValue: 0)
  final int? durationDays;

  @JsonKey(defaultValue: 0)
  final int? trialDays;

  final PlanFeaturesEntity? planFeatures;

  final BillingCycle? billingCycle;

  @JsonKey(defaultValue: true)
  final bool? isActive;

  @JsonKey(defaultValue: 0)
  final int? sortOrder;

  const SubscriptionPlanEntity({
    this.forSellers,
    this.id,
    this.name,
    this.displayName,
    this.description,
    this.price,
    this.currency,
    this.durationDays,
    this.trialDays,
    this.planFeatures,
    this.billingCycle,
    this.isActive,
    this.sortOrder,
  });

  SubscriptionPlanEntity copyWith({
    List<SellerType>? forSellers,
    String? id,
    String? name,
    String? displayName,
    String? description,
    double? price,
    String? currency,
    int? durationDays,
    int? trialDays,
    PlanFeaturesEntity? planFeatures,
    BillingCycle? billingCycle,
    bool? isActive,
    int? sortOrder,
  }) {
    return SubscriptionPlanEntity(
      forSellers: forSellers ?? this.forSellers,
      id: id ?? this.id,
      name: name ?? this.name,
      displayName: displayName ?? this.displayName,
      description: description ?? this.description,
      price: price ?? this.price,
      currency: currency ?? this.currency,
      durationDays: durationDays ?? this.durationDays,
      trialDays: trialDays ?? this.trialDays,
      planFeatures: planFeatures ?? this.planFeatures,
      billingCycle: billingCycle ?? this.billingCycle,
      isActive: isActive ?? this.isActive,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }

  factory SubscriptionPlanEntity.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionPlanEntityFromJson(json);

  Map<String, dynamic> toJson() => _$SubscriptionPlanEntityToJson(this);

  @override
  List<Object?> get props => [
        forSellers,
        id,
        name,
        displayName,
        description,
        price,
        currency,
        durationDays,
        trialDays,
        planFeatures,
        billingCycle,
        isActive,
        sortOrder,
      ];
}
