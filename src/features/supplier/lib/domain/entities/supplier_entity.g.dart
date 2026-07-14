// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplier_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupplierEntity _$SupplierEntityFromJson(Map<String, dynamic> json) =>
    SupplierEntity(
      name: json['name'] as String?,
      companyName: json['companyName'] as String?,
      companyAddress: json['companyAddress'] == null
          ? null
          : AddressEntity.fromJson(
              json['companyAddress'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$SupplierEntityToJson(SupplierEntity instance) =>
    <String, dynamic>{
      'name': ?instance.name,
      'companyName': ?instance.companyName,
      'companyAddress': ?instance.companyAddress?.toJson(),
    };
