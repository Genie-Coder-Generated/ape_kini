// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'due_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DueEntity _$DueEntityFromJson(
  Map<String, dynamic> json,
) =>
    DueEntity(
      id: json['id'] as String?,
      imgUrl: json['imgUrl'] as String?,
      details: json['details'] as String?,
      amount: json['amount'] as double?,
      createdAt: json['createdAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
      createdBy: json['createdBy'] == null
          ? null
          : StaffEntity.fromJson(
              json['createdBy'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$DueEntityToJson(
  DueEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);

  writeNotNull('imgUrl', instance.imgUrl);

  writeNotNull('details', instance.details);

  writeNotNull('amount', instance.amount);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('updatedAt', instance.updatedAt);

  writeNotNull('createdBy', instance.createdBy);

  return val;
}
