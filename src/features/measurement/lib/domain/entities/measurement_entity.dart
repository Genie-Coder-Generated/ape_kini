import 'package:measurement/data/enums/measurement_type.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:measurement/measurement.dart';

// Auto generate Measurement entity from json and to json
part 'measurement_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class MeasurementEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  final String? baseUnit;

  final DateTime? createdAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  final MeasurementType? name;

  final String? description;

  const MeasurementEntity({
    this.id,
    this.baseUnit,
    this.createdAt,
    this.updatedAt,
    this.name,
    this.description,
  });

  MeasurementEntity copyWith({
    String? id,
    String? baseUnit,
    DateTime? createdAt,
    DateTime? updatedAt,
    MeasurementType? name,
    String? description,
  }) {
    return MeasurementEntity(
      id: id ?? this.id,
      baseUnit: baseUnit ?? this.baseUnit,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      name: name ?? this.name,
      description: description ?? this.description,
    );
  }

  factory MeasurementEntity.fromJson(Map<String, dynamic> json) =>
      _$MeasurementEntityFromJson(json);

  Map<String, dynamic> toJson() => _$MeasurementEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        baseUnit,
        createdAt,
        updatedAt,
        name,
        description,
      ];
}
