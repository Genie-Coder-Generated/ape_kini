import 'package:json_annotation/json_annotation.dart';
import 'package:commission_rule/domain/entities/commission_condition_entity.dart';
// import 'package:commission_rule/commission_rule.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate CommissionRule entity from json and to json
part 'commission_condition_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class CommissionConditionModel extends CommissionConditionEntity {
  const CommissionConditionModel({
    super.minOrderAmount,
    super.maxOrderAmount,
    super.categoryRestriction,
  });

  factory CommissionConditionModel.fromJson(Map<String, dynamic> json) =>
      _$CommissionConditionModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$CommissionConditionModelToJson(this);
}
