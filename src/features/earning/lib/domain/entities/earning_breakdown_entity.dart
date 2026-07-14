import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:earning/earning.dart';

// Auto generate Earning entity from json and to json
part 'earning_breakdown_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class EarningBreakdownEntity extends Equatable {
  // todo! create your required fields

  @JsonKey(defaultValue: 0)
  final double? baseAmount;

  @JsonKey(defaultValue: 0)
  final double? bonusAmount;

  @JsonKey(defaultValue: 0)
  final double? tipAmount;

  @JsonKey(defaultValue: 0)
  final double? penaltyAmount;

  @JsonKey(defaultValue: 0)
  final double? netAmount;

  const EarningBreakdownEntity({
    this.baseAmount,
    this.bonusAmount,
    this.tipAmount,
    this.penaltyAmount,
    this.netAmount,
  });

  EarningBreakdownEntity copyWith({
    double? baseAmount,
    double? bonusAmount,
    double? tipAmount,
    double? penaltyAmount,
    double? netAmount,
  }) {
    return EarningBreakdownEntity(
      baseAmount: baseAmount ?? this.baseAmount,
      bonusAmount: bonusAmount ?? this.bonusAmount,
      tipAmount: tipAmount ?? this.tipAmount,
      penaltyAmount: penaltyAmount ?? this.penaltyAmount,
      netAmount: netAmount ?? this.netAmount,
    );
  }

  factory EarningBreakdownEntity.fromJson(Map<String, dynamic> json) =>
      _$EarningBreakdownEntityFromJson(json);

  Map<String, dynamic> toJson() => _$EarningBreakdownEntityToJson(this);

  @override
  List<Object?> get props => [
        baseAmount,
        bonusAmount,
        tipAmount,
        penaltyAmount,
        netAmount,
      ];
}
