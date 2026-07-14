// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'staff_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StaffEntity _$StaffEntityFromJson(
  Map<String, dynamic> json,
) =>
    StaffEntity(
      id: json['id'] as String?,
      userId: json['userId'] as String?,
      imgUrl: json['imgUrl'] as String?,
      name: json['name'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      rating: json['rating'] as double?,
      isOnline: json['isOnline'] as bool?,
      createdAt: json['createdAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
      address: json['address'] == null
          ? null
          : AddressEntity.fromJson(
              json['address'] as Map<String, dynamic>,
            ),
      accessPermission: json['accessPermission'] == null
          ? null
          : AccessPermissionEntity.fromJson(
              json['accessPermission'] as Map<String, dynamic>,
            ),
      staffRole: json['staffRole'] as StaffRole?,
      employmentStatus: json['employmentStatus'] as EmploymentStatus?,
      workingStatus: json['workingStatus'] as WorkingStatus?,
    );

Map<String, dynamic> _$StaffEntityToJson(
  StaffEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);

  writeNotNull('userId', instance.userId);

  writeNotNull('imgUrl', instance.imgUrl);

  writeNotNull('name', instance.name);

  writeNotNull('email', instance.email);

  writeNotNull('phone', instance.phone);

  writeNotNull('rating', instance.rating);

  writeNotNull('isOnline', instance.isOnline);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('updatedAt', instance.updatedAt);

  writeNotNull('address', instance.address);

  writeNotNull('accessPermission', instance.accessPermission);

  writeNotNull('staffRole', instance.staffRole);

  writeNotNull('employmentStatus', instance.employmentStatus);

  writeNotNull('workingStatus', instance.workingStatus);

  return val;
}
