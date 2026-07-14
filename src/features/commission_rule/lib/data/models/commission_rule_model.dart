import 'package:commission_rule/data/enums/commission_applies_to.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:commission_rule/domain/entities/commission_rule_entity.dart';
// import 'package:commission_rule/commission_rule.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate CommissionRule entity from json and to json
part 'commission_rule_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class CommissionRuleModel extends CommissionRuleEntity {
  const CommissionRuleModel({
    super.id,
    super.name,
    super.description,
    super.commissionPercent,
    super.minAmount,
    super.maxAmount,
    super.isActive,
    super.createdAt,
    super.updatedAt,
    super.appliesTo,
  });

  factory CommissionRuleModel.fromJson(Map<String, dynamic> json) =>
      _$CommissionRuleModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$CommissionRuleModelToJson(this);
}
