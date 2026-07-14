import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:supplier/supplier.dart';

// Auto generate Supplier entity from json and to json
part 'supplier_bank_account_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SupplierBankAccountEntity extends Equatable {
  // todo! create your required fields

  final String? accountName;

  final String? accountNumber;

  final String? bankName;

  final String? branchName;

  final String? routingNumber;

  const SupplierBankAccountEntity({
    this.accountName,
    this.accountNumber,
    this.bankName,
    this.branchName,
    this.routingNumber,
  });

  SupplierBankAccountEntity copyWith({
    String? accountName,
    String? accountNumber,
    String? bankName,
    String? branchName,
    String? routingNumber,
  }) {
    return SupplierBankAccountEntity(
      accountName: accountName ?? this.accountName,
      accountNumber: accountNumber ?? this.accountNumber,
      bankName: bankName ?? this.bankName,
      branchName: branchName ?? this.branchName,
      routingNumber: routingNumber ?? this.routingNumber,
    );
  }

  factory SupplierBankAccountEntity.fromJson(Map<String, dynamic> json) =>
      _$SupplierBankAccountEntityFromJson(json);

  Map<String, dynamic> toJson() => _$SupplierBankAccountEntityToJson(this);

  @override
  List<Object?> get props => [
        accountName,
        accountNumber,
        bankName,
        branchName,
        routingNumber,
      ];
}
