// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminEntity _$AdminEntityFromJson(
  Map<String, dynamic> json,
) =>
    AdminEntity(
      id: json['id'] as String?,
      imgUrl: json['imgUrl'] as String?,
      name: json['name'] as String?,
      phone: json['phone'] as String?,
      isAvailable: json['isAvailable'] as bool?,
      cratedAt: json['cratedAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
      address: json['address'] == null
          ? null
          : AddressEntity.fromJson(
              json['address'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$AdminEntityToJson(
  AdminEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);

  writeNotNull('imgUrl', instance.imgUrl);

  writeNotNull('name', instance.name);

  writeNotNull('phone', instance.phone);

  writeNotNull('isAvailable', instance.isAvailable);

  writeNotNull('cratedAt', instance.cratedAt);

  writeNotNull('updatedAt', instance.updatedAt);

  writeNotNull('address', instance.address);

  return val;
}
