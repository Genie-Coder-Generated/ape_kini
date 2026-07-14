// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'address_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddressEntity _$AddressEntityFromJson(Map<String, dynamic> json) =>
    AddressEntity(
      id: json['id'] as String?,
      location: json['location'] == null
          ? null
          : LocationEntity.fromJson(json['location'] as Map<String, dynamic>),
      street: json['street'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      area: json['area'] as String?,
      postalCode: json['postalCode'] as String?,
      country: json['country'] as String?,
    );

Map<String, dynamic> _$AddressEntityToJson(AddressEntity instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'location': ?instance.location?.toJson(),
      'street': ?instance.street,
      'city': ?instance.city,
      'state': ?instance.state,
      'area': ?instance.area,
      'postalCode': ?instance.postalCode,
      'country': ?instance.country,
    };
