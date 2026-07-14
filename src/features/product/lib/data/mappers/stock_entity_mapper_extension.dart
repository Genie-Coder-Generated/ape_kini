import 'package:product/data/models/stock_model.dart';
import 'package:product/domain/entities/stock_entity.dart';

extension StockModelToEntity on StockModel {
  StockEntity toEntity() {
    return StockEntity(
        stockId: stockId,
        quantity: quantity,
        minStockAlert: minStockAlert,
        baseUnitQuantity: baseUnitQuantity,
        createdAt: createdAt,
        updatedAt: updatedAt,
        unit: unit,
        inStock: inStock);
  }
}

extension StockEntityToModel on StockEntity {
  StockModel toModel() {
    return StockModel(
        stockId: stockId,
        quantity: quantity,
        minStockAlert: minStockAlert,
        baseUnitQuantity: baseUnitQuantity,
        createdAt: createdAt,
        updatedAt: updatedAt,
        unit: unit,
        inStock: inStock);
  }
}
