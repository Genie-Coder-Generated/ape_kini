import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:subscription_plan/subscription_plan.dart';

// Auto generate SubscriptionPlan entity from json and to json
part 'plan_features_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class PlanFeaturesEntity extends Equatable {
  // todo! create your required fields

  @JsonKey(defaultValue: 0)
  final int? maxProducts;

  @JsonKey(defaultValue: 0)
  final int? maxStaff;

  @JsonKey(defaultValue: 0)
  final int? maxOrders;

  @JsonKey(defaultValue: 0)
  final int? storageGB;

  @JsonKey(defaultValue: true)
  final bool? analyticsEnabled;

  @JsonKey(defaultValue: true)
  final bool? prioritySupport;

  @JsonKey(defaultValue: true)
  final bool? customDomain;

  const PlanFeaturesEntity({
    this.maxProducts,
    this.maxStaff,
    this.maxOrders,
    this.storageGB,
    this.analyticsEnabled,
    this.prioritySupport,
    this.customDomain,
  });

  PlanFeaturesEntity copyWith({
    int? maxProducts,
    int? maxStaff,
    int? maxOrders,
    int? storageGB,
    bool? analyticsEnabled,
    bool? prioritySupport,
    bool? customDomain,
  }) {
    return PlanFeaturesEntity(
      maxProducts: maxProducts ?? this.maxProducts,
      maxStaff: maxStaff ?? this.maxStaff,
      maxOrders: maxOrders ?? this.maxOrders,
      storageGB: storageGB ?? this.storageGB,
      analyticsEnabled: analyticsEnabled ?? this.analyticsEnabled,
      prioritySupport: prioritySupport ?? this.prioritySupport,
      customDomain: customDomain ?? this.customDomain,
    );
  }

  factory PlanFeaturesEntity.fromJson(Map<String, dynamic> json) =>
      _$PlanFeaturesEntityFromJson(json);

  Map<String, dynamic> toJson() => _$PlanFeaturesEntityToJson(this);

  @override
  List<Object?> get props => [
        maxProducts,
        maxStaff,
        maxOrders,
        storageGB,
        analyticsEnabled,
        prioritySupport,
        customDomain,
      ];
}
