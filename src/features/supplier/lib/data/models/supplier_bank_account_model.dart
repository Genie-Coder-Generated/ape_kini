import 'package:json_annotation/json_annotation.dart';
import 'package:supplier/domain/entities/supplier_bank_account_entity.dart';
// import 'package:supplier/supplier.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Supplier entity from json and to json
part 'supplier_bank_account_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SupplierBankAccountModel extends SupplierBankAccountEntity {
  const SupplierBankAccountModel({
    super.accountName,
    super.accountNumber,
    super.bankName,
    super.branchName,
    super.routingNumber,
  });

  factory SupplierBankAccountModel.fromJson(Map<String, dynamic> json) =>
      _$SupplierBankAccountModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SupplierBankAccountModelToJson(this);
}
