// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserEntity _$UserEntityFromJson(
  Map<String, dynamic> json,
) =>
    UserEntity(
      uid: json['uid'] as String?,
      avatarUrl: json['avatarUrl'] as String?,
      name: json['name'] as String?,
      preferredLanguage: json['preferredLanguage'] as String?,
      email: json['email'] as String?,
      mobile: json['mobile'] as String?,
      totalPurchases: json['totalPurchases'] as double?,
      totalSales: json['totalSales'] as double?,
      isActive: json['isActive'] as bool?,
      isBlocked: json['isBlocked'] as bool?,
      location: json['location'] == null
          ? null
          : LocationEntity.fromJson(
              json['location'] as Map<String, dynamic>,
            ),
      createdAt: json['createdAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
      address: json['address'] == null
          ? null
          : AddressEntity.fromJson(
              json['address'] as Map<String, dynamic>,
            ),
      userType: json['userType'] as UserType?,
    );

Map<String, dynamic> _$UserEntityToJson(
  UserEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('uid', instance.uid);

  writeNotNull('avatarUrl', instance.avatarUrl);

  writeNotNull('name', instance.name);

  writeNotNull('preferredLanguage', instance.preferredLanguage);

  writeNotNull('email', instance.email);

  writeNotNull('mobile', instance.mobile);

  writeNotNull('totalPurchases', instance.totalPurchases);

  writeNotNull('totalSales', instance.totalSales);

  writeNotNull('isActive', instance.isActive);

  writeNotNull('isBlocked', instance.isBlocked);

  writeNotNull('location', instance.location);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('updatedAt', instance.updatedAt);

  writeNotNull('address', instance.address);

  writeNotNull('userType', instance.userType);

  return val;
}
