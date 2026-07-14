import 'package:batch_loss/data/enums/return_reason.dart';

import 'package:batch_loss/data/enums/return_reason.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:batch_loss/domain/entities/return_policy_entity.dart';
// import 'package:batch_loss/batch_loss.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate BatchLoss entity from json and to json
part 'return_policy_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ReturnPolicyModel extends ReturnPolicyEntity {
  const ReturnPolicyModel({
    super.allowedReasons,
    super.disallowedReasons,
    super.maxDaysAfterPurchase,
    super.allowReturn,
  });

  factory ReturnPolicyModel.fromJson(Map<String, dynamic> json) =>
      _$ReturnPolicyModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ReturnPolicyModelToJson(this);
}
