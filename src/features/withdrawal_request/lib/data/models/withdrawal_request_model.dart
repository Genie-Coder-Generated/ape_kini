import 'package:withdrawal_request/data/enums/withdrawal_method.dart';

import 'package:withdrawal_request/data/enums/withdrawal_status.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:withdrawal_request/domain/entities/withdrawal_request_entity.dart';
// import 'package:withdrawal_request/withdrawal_request.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate WithdrawalRequest entity from json and to json
part 'withdrawal_request_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class WithdrawalRequestModel extends WithdrawalRequestEntity {
  const WithdrawalRequestModel({
    super.id,
    super.accountNumber,
    super.amount,
    super.processedAt,
    super.createdAt,
    super.shop,
    super.processedBy,
    super.paymentMethod,
    super.status,
  });

  factory WithdrawalRequestModel.fromJson(Map<String, dynamic> json) =>
      _$WithdrawalRequestModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$WithdrawalRequestModelToJson(this);
}
