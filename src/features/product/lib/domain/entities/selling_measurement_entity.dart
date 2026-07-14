import 'package:measurement/data/enums/measurement_type.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:product/product.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

// Auto generate Product entity from json and to json
part 'selling_measurement_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SellingMeasurementEntity extends Equatable {
  // todo! create your required fields

  final List<SellingUnitEntity>? sellingUnits;

  final String? id;

  final DateTime? createdAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  final MeasurementType? name;

  final String? description;

  final String? defaultUnitId;

  final String? baseUnitId;

  const SellingMeasurementEntity({
    this.sellingUnits,
    this.id,
    this.createdAt,
    this.updatedAt,
    this.name,
    this.description,
    this.defaultUnitId,
    this.baseUnitId,
  });

  SellingMeasurementEntity copyWith({
    List<SellingUnitEntity>? sellingUnits,
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    MeasurementType? name,
    String? description,
    String? defaultUnitId,
    String? baseUnitId,
  }) {
    return SellingMeasurementEntity(
      sellingUnits: sellingUnits ?? this.sellingUnits,
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      name: name ?? this.name,
      description: description ?? this.description,
      defaultUnitId: defaultUnitId ?? this.defaultUnitId,
      baseUnitId: baseUnitId ?? this.baseUnitId,
    );
  }

  factory SellingMeasurementEntity.fromJson(Map<String, dynamic> json) =>
      _$SellingMeasurementEntityFromJson(json);

  Map<String, dynamic> toJson() => _$SellingMeasurementEntityToJson(this);

  @override
  List<Object?> get props => [
        sellingUnits,
        id,
        createdAt,
        updatedAt,
        name,
        description,
        defaultUnitId,
        baseUnitId,
      ];
}
