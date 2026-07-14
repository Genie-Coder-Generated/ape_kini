// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileModel _$ProfileModelFromJson(Map<String, dynamic> json) => ProfileModel(
  id: json['id'] as String?,
  imgUrl: json['imgUrl'] as String?,
  name: json['name'] as String?,
  phone: json['phone'] as String?,
  address: json['address'] == null
      ? null
      : AddressEntity.fromJson(json['address'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ProfileModelToJson(ProfileModel instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'imgUrl': ?instance.imgUrl,
      'name': ?instance.name,
      'phone': ?instance.phone,
      'address': ?instance.address?.toJson(),
    };
