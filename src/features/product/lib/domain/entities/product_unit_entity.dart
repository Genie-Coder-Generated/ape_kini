import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:product/product.dart';

// Auto generate Product entity from json and to json
part 'product_unit_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ProductUnitEntity extends Equatable {
  // todo! create your required fields

  @JsonKey(defaultValue: 0)
  final double? conversionFactor;

  final String? name;

  const ProductUnitEntity({
    this.conversionFactor,
    this.name,
  });

  ProductUnitEntity copyWith({
    double? conversionFactor,
    String? name,
  }) {
    return ProductUnitEntity(
      conversionFactor: conversionFactor ?? this.conversionFactor,
      name: name ?? this.name,
    );
  }

  factory ProductUnitEntity.fromJson(Map<String, dynamic> json) =>
      _$ProductUnitEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ProductUnitEntityToJson(this);

  @override
  List<Object?> get props => [
        conversionFactor,
        name,
      ];
}
