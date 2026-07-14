import 'package:batch_loss/data/enums/return_reason.dart';

import 'package:batch_loss/data/enums/return_reason.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:batch_loss/batch_loss.dart';

// Auto generate BatchLoss entity from json and to json
part 'return_policy_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ReturnPolicyEntity extends Equatable {
  // todo! create your required fields

  final List<ReturnReason>? allowedReasons;

  final List<ReturnReason>? disallowedReasons;

  @JsonKey(defaultValue: 0)
  final int? maxDaysAfterPurchase;

  @JsonKey(defaultValue: true)
  final bool? allowReturn;

  const ReturnPolicyEntity({
    this.allowedReasons,
    this.disallowedReasons,
    this.maxDaysAfterPurchase,
    this.allowReturn,
  });

  ReturnPolicyEntity copyWith({
    List<ReturnReason>? allowedReasons,
    List<ReturnReason>? disallowedReasons,
    int? maxDaysAfterPurchase,
    bool? allowReturn,
  }) {
    return ReturnPolicyEntity(
      allowedReasons: allowedReasons ?? this.allowedReasons,
      disallowedReasons: disallowedReasons ?? this.disallowedReasons,
      maxDaysAfterPurchase: maxDaysAfterPurchase ?? this.maxDaysAfterPurchase,
      allowReturn: allowReturn ?? this.allowReturn,
    );
  }

  factory ReturnPolicyEntity.fromJson(Map<String, dynamic> json) =>
      _$ReturnPolicyEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ReturnPolicyEntityToJson(this);

  @override
  List<Object?> get props => [
        allowedReasons,
        disallowedReasons,
        maxDaysAfterPurchase,
        allowReturn,
      ];
}
