// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplier_bank_account_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupplierBankAccountEntity _$SupplierBankAccountEntityFromJson(
  Map<String, dynamic> json,
) => SupplierBankAccountEntity(
  accountName: json['accountName'] as String?,
  accountNumber: json['accountNumber'] as String?,
  bankName: json['bankName'] as String?,
  branchName: json['branchName'] as String?,
  routingNumber: json['routingNumber'] as String?,
);

Map<String, dynamic> _$SupplierBankAccountEntityToJson(
  SupplierBankAccountEntity instance,
) => <String, dynamic>{
  'accountName': ?instance.accountName,
  'accountNumber': ?instance.accountNumber,
  'bankName': ?instance.bankName,
  'branchName': ?instance.branchName,
  'routingNumber': ?instance.routingNumber,
};
