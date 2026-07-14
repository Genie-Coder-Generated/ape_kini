import 'package:cash/data/models/cash_model.dart';
import 'package:cash/domain/entities/cash_entity.dart';

extension CashModelToEntity on CashModel {
  CashEntity toEntity() {
    return CashEntity(
        shopId: shopId,
        id: id,
        notes: notes,
        closingBalance: closingBalance,
        date: date,
        createdAt: createdAt,
        updatedAt: updatedAt);
  }
}

extension CashEntityToModel on CashEntity {
  CashModel toModel() {
    return CashModel(
        shopId: shopId,
        id: id,
        notes: notes,
        closingBalance: closingBalance,
        date: date,
        createdAt: createdAt,
        updatedAt: updatedAt);
  }
}
