import 'package:json_annotation/json_annotation.dart';
import 'package:product/domain/entities/stock_entity.dart';
// import 'package:product/product.dart';

import 'package:unit/domain/entities/unit_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Product entity from json and to json
part 'stock_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class StockModel extends StockEntity {
  const StockModel({
    super.stockId,
    super.quantity,
    super.minStockAlert,
    super.baseUnitQuantity,
    super.createdAt,
    super.updatedAt,
    super.unit,
    super.inStock,
  });

  factory StockModel.fromJson(Map<String, dynamic> json) =>
      _$StockModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$StockModelToJson(this);
}
