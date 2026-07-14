// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileEntity _$ProfileEntityFromJson(Map<String, dynamic> json) =>
    ProfileEntity(
      id: json['id'] as String?,
      imgUrl: json['imgUrl'] as String?,
      name: json['name'] as String?,
      phone: json['phone'] as String?,
      address: json['address'] == null
          ? null
          : AddressEntity.fromJson(json['address'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ProfileEntityToJson(ProfileEntity instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'imgUrl': ?instance.imgUrl,
      'name': ?instance.name,
      'phone': ?instance.phone,
      'address': ?instance.address?.toJson(),
    };
