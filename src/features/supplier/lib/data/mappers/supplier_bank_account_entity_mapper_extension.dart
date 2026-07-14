import 'package:supplier/data/models/supplier_bank_account_model.dart';
import 'package:supplier/domain/entities/supplier_bank_account_entity.dart';

extension SupplierBankAccountModelToEntity on SupplierBankAccountModel {
  SupplierBankAccountEntity toEntity() {
    return SupplierBankAccountEntity(
        accountName: accountName,
        accountNumber: accountNumber,
        bankName: bankName,
        branchName: branchName,
        routingNumber: routingNumber);
  }
}

extension SupplierBankAccountEntityToModel on SupplierBankAccountEntity {
  SupplierBankAccountModel toModel() {
    return SupplierBankAccountModel(
        accountName: accountName,
        accountNumber: accountNumber,
        bankName: bankName,
        branchName: branchName,
        routingNumber: routingNumber);
  }
}
