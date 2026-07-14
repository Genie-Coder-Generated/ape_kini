import 'package:withdrawal_request/data/models/withdrawal_account_model.dart';
import 'package:withdrawal_request/domain/entities/withdrawal_account_entity.dart';

extension WithdrawalAccountModelToEntity on WithdrawalAccountModel {
  WithdrawalAccountEntity toEntity() {
    return WithdrawalAccountEntity(
        accountHolderName: accountHolderName,
        accountNumber: accountNumber,
        bankName: bankName,
        branchName: branchName,
        routingNumber: routingNumber);
  }
}

extension WithdrawalAccountEntityToModel on WithdrawalAccountEntity {
  WithdrawalAccountModel toModel() {
    return WithdrawalAccountModel(
        accountHolderName: accountHolderName,
        accountNumber: accountNumber,
        bankName: bankName,
        branchName: branchName,
        routingNumber: routingNumber);
  }
}
