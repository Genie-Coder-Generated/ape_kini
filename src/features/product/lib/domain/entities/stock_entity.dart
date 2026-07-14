import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:product/product.dart';

import 'package:unit/domain/entities/unit_entity.dart';

// Auto generate Product entity from json and to json
part 'stock_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class StockEntity extends Equatable {
  // todo! create your required fields

  final String? stockId;

  @JsonKey(defaultValue: 0)
  final double? quantity;

  @JsonKey(defaultValue: 0)
  final double? minStockAlert;

  @JsonKey(defaultValue: 0)
  final double? baseUnitQuantity;

  final DateTime? createdAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  final UnitEntity? unit;

  @JsonKey(defaultValue: true)
  final bool? inStock;

  const StockEntity({
    this.stockId,
    this.quantity,
    this.minStockAlert,
    this.baseUnitQuantity,
    this.createdAt,
    this.updatedAt,
    this.unit,
    this.inStock,
  });

  StockEntity copyWith({
    String? stockId,
    double? quantity,
    double? minStockAlert,
    double? baseUnitQuantity,
    DateTime? createdAt,
    DateTime? updatedAt,
    UnitEntity? unit,
    bool? inStock,
  }) {
    return StockEntity(
      stockId: stockId ?? this.stockId,
      quantity: quantity ?? this.quantity,
      minStockAlert: minStockAlert ?? this.minStockAlert,
      baseUnitQuantity: baseUnitQuantity ?? this.baseUnitQuantity,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      unit: unit ?? this.unit,
      inStock: inStock ?? this.inStock,
    );
  }

  factory StockEntity.fromJson(Map<String, dynamic> json) =>
      _$StockEntityFromJson(json);

  Map<String, dynamic> toJson() => _$StockEntityToJson(this);

  @override
  List<Object?> get props => [
        stockId,
        quantity,
        minStockAlert,
        baseUnitQuantity,
        createdAt,
        updatedAt,
        unit,
        inStock,
      ];
}
