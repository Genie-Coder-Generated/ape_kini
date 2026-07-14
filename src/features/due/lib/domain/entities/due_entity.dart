import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:due/due.dart';

import 'package:staff/domain/entities/staff_entity.dart';

// Auto generate Due entity from json and to json
part 'due_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class DueEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  final String? imgUrl;

  final String? details;

  @JsonKey(defaultValue: 0)
  final double? amount;

  final DateTime? createdAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  final StaffEntity? createdBy;

  const DueEntity({
    this.id,
    this.imgUrl,
    this.details,
    this.amount,
    this.createdAt,
    this.updatedAt,
    this.createdBy,
  });

  DueEntity copyWith({
    String? id,
    String? imgUrl,
    String? details,
    double? amount,
    DateTime? createdAt,
    DateTime? updatedAt,
    StaffEntity? createdBy,
  }) {
    return DueEntity(
      id: id ?? this.id,
      imgUrl: imgUrl ?? this.imgUrl,
      details: details ?? this.details,
      amount: amount ?? this.amount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      createdBy: createdBy ?? this.createdBy,
    );
  }

  DueEntity copyWithImageInfo({
    required DueEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      id: fileResponseEntity?.fileName,
      imgUrl: fileResponseEntity?.imgUrl,
    );
  }

  factory DueEntity.fromJson(Map<String, dynamic> json) =>
      _$DueEntityFromJson(json);

  Map<String, dynamic> toJson() => _$DueEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        imgUrl,
        details,
        amount,
        createdAt,
        updatedAt,
        createdBy,
      ];
}
