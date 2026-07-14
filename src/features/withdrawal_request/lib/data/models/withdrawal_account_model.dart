import 'package:json_annotation/json_annotation.dart';
import 'package:withdrawal_request/domain/entities/withdrawal_account_entity.dart';
// import 'package:withdrawal_request/withdrawal_request.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate WithdrawalRequest entity from json and to json
part 'withdrawal_account_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class WithdrawalAccountModel extends WithdrawalAccountEntity {
  const WithdrawalAccountModel({
    super.accountHolderName,
    super.accountNumber,
    super.bankName,
    super.branchName,
    super.routingNumber,
  });

  factory WithdrawalAccountModel.fromJson(Map<String, dynamic> json) =>
      _$WithdrawalAccountModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$WithdrawalAccountModelToJson(this);
}
