// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'withdrawal_account_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WithdrawalAccountModel _$WithdrawalAccountModelFromJson(
        Map<String, dynamic> json) =>
    WithdrawalAccountModel(
      accountHolderName: json['accountHolderName'] as String?,
      accountNumber: json['accountNumber'] as String?,
      bankName: json['bankName'] as String?,
      branchName: json['branchName'] as String?,
      routingNumber: json['routingNumber'] as String?,
    );

Map<String, dynamic> _$WithdrawalAccountModelToJson(
  WithdrawalAccountModel instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('accountHolderName', instance.accountHolderName);

  writeNotNull('accountNumber', instance.accountNumber);

  writeNotNull('bankName', instance.bankName);

  writeNotNull('branchName', instance.branchName);

  writeNotNull('routingNumber', instance.routingNumber);

  return val;
}
