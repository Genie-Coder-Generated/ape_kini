// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'address_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddressModel _$AddressModelFromJson(Map<String, dynamic> json) => AddressModel(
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

Map<String, dynamic> _$AddressModelToJson(AddressModel instance) =>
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
