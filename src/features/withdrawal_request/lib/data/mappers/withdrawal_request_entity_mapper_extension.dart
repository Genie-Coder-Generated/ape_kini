import 'package:withdrawal_request/data/models/withdrawal_request_model.dart';
import 'package:withdrawal_request/domain/entities/withdrawal_request_entity.dart';

extension WithdrawalRequestModelToEntity on WithdrawalRequestModel {
  WithdrawalRequestEntity toEntity() {
    return WithdrawalRequestEntity(
        id: id,
        accountNumber: accountNumber,
        amount: amount,
        processedAt: processedAt,
        createdAt: createdAt,
        shop: shop,
        processedBy: processedBy,
        paymentMethod: paymentMethod,
        status: status);
  }
}

extension WithdrawalRequestEntityToModel on WithdrawalRequestEntity {
  WithdrawalRequestModel toModel() {
    return WithdrawalRequestModel(
        id: id,
        accountNumber: accountNumber,
        amount: amount,
        processedAt: processedAt,
        createdAt: createdAt,
        shop: shop,
        processedBy: processedBy,
        paymentMethod: paymentMethod,
        status: status);
  }
}
