import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:commission_rule/commission_rule.dart';

// Auto generate CommissionRule entity from json and to json
part 'commission_condition_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class CommissionConditionEntity extends Equatable {
  // todo! create your required fields

  @JsonKey(defaultValue: 0)
  final double? minOrderAmount;

  @JsonKey(defaultValue: 0)
  final double? maxOrderAmount;

  final List<String>? categoryRestriction;

  const CommissionConditionEntity({
    this.minOrderAmount,
    this.maxOrderAmount,
    this.categoryRestriction,
  });

  CommissionConditionEntity copyWith({
    double? minOrderAmount,
    double? maxOrderAmount,
    List<String>? categoryRestriction,
  }) {
    return CommissionConditionEntity(
      minOrderAmount: minOrderAmount ?? this.minOrderAmount,
      maxOrderAmount: maxOrderAmount ?? this.maxOrderAmount,
      categoryRestriction: categoryRestriction ?? this.categoryRestriction,
    );
  }

  factory CommissionConditionEntity.fromJson(Map<String, dynamic> json) =>
      _$CommissionConditionEntityFromJson(json);

  Map<String, dynamic> toJson() => _$CommissionConditionEntityToJson(this);

  @override
  List<Object?> get props => [
        minOrderAmount,
        maxOrderAmount,
        categoryRestriction,
      ];
}
