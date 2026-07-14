import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:unit/unit.dart';

// Auto generate Unit entity from json and to json
part 'unit_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class UnitEntity extends Equatable {
  // todo! create your required fields

  final String? unitId;

  final String? unitName;

  final String? shortName;

  @JsonKey(defaultValue: 0)
  final double? conversionFactor;

  final DateTime? createdAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  const UnitEntity({
    this.unitId,
    this.unitName,
    this.shortName,
    this.conversionFactor,
    this.createdAt,
    this.updatedAt,
  });

  UnitEntity copyWith({
    String? unitId,
    String? unitName,
    String? shortName,
    double? conversionFactor,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UnitEntity(
      unitId: unitId ?? this.unitId,
      unitName: unitName ?? this.unitName,
      shortName: shortName ?? this.shortName,
      conversionFactor: conversionFactor ?? this.conversionFactor,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory UnitEntity.fromJson(Map<String, dynamic> json) =>
      _$UnitEntityFromJson(json);

  Map<String, dynamic> toJson() => _$UnitEntityToJson(this);

  @override
  List<Object?> get props => [
        unitId,
        unitName,
        shortName,
        conversionFactor,
        createdAt,
        updatedAt,
      ];
}
