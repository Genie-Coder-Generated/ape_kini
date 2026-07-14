// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplier_bank_account_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupplierBankAccountModel _$SupplierBankAccountModelFromJson(
  Map<String, dynamic> json,
) => SupplierBankAccountModel(
  accountName: json['accountName'] as String?,
  accountNumber: json['accountNumber'] as String?,
  bankName: json['bankName'] as String?,
  branchName: json['branchName'] as String?,
  routingNumber: json['routingNumber'] as String?,
);

Map<String, dynamic> _$SupplierBankAccountModelToJson(
  SupplierBankAccountModel instance,
) => <String, dynamic>{
  'accountName': ?instance.accountName,
  'accountNumber': ?instance.accountNumber,
  'bankName': ?instance.bankName,
  'branchName': ?instance.branchName,
  'routingNumber': ?instance.routingNumber,
};
