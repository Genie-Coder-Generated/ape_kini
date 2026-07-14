import 'package:json_annotation/json_annotation.dart';
import 'package:earning/domain/entities/earning_breakdown_entity.dart';
// import 'package:earning/earning.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Earning entity from json and to json
part 'earning_breakdown_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class EarningBreakdownModel extends EarningBreakdownEntity {
  const EarningBreakdownModel({
    super.baseAmount,
    super.bonusAmount,
    super.tipAmount,
    super.penaltyAmount,
    super.netAmount,
  });

  factory EarningBreakdownModel.fromJson(Map<String, dynamic> json) =>
      _$EarningBreakdownModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$EarningBreakdownModelToJson(this);
}
