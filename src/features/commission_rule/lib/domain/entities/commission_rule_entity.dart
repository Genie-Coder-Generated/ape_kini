import 'package:commission_rule/data/enums/commission_applies_to.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:commission_rule/commission_rule.dart';

// Auto generate CommissionRule entity from json and to json
part 'commission_rule_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class CommissionRuleEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  final String? name;

  final String? description;

  @JsonKey(defaultValue: 0)
  final double? commissionPercent;

  @JsonKey(defaultValue: 0)
  final double? minAmount;

  @JsonKey(defaultValue: 0)
  final double? maxAmount;

  @JsonKey(defaultValue: true)
  final bool? isActive;

  final DateTime? createdAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  final CommissionAppliesTo? appliesTo;

  const CommissionRuleEntity({
    this.id,
    this.name,
    this.description,
    this.commissionPercent,
    this.minAmount,
    this.maxAmount,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.appliesTo,
  });

  CommissionRuleEntity copyWith({
    String? id,
    String? name,
    String? description,
    double? commissionPercent,
    double? minAmount,
    double? maxAmount,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    CommissionAppliesTo? appliesTo,
  }) {
    return CommissionRuleEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      commissionPercent: commissionPercent ?? this.commissionPercent,
      minAmount: minAmount ?? this.minAmount,
      maxAmount: maxAmount ?? this.maxAmount,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      appliesTo: appliesTo ?? this.appliesTo,
    );
  }

  factory CommissionRuleEntity.fromJson(Map<String, dynamic> json) =>
      _$CommissionRuleEntityFromJson(json);

  Map<String, dynamic> toJson() => _$CommissionRuleEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        commissionPercent,
        minAmount,
        maxAmount,
        isActive,
        createdAt,
        updatedAt,
        appliesTo,
      ];
}
