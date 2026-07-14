// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplier_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupplierModel _$SupplierModelFromJson(Map<String, dynamic> json) =>
    SupplierModel(
      name: json['name'] as String?,
      companyName: json['companyName'] as String?,
      companyAddress: json['companyAddress'] == null
          ? null
          : AddressEntity.fromJson(
              json['companyAddress'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$SupplierModelToJson(SupplierModel instance) =>
    <String, dynamic>{
      'name': ?instance.name,
      'companyName': ?instance.companyName,
      'companyAddress': ?instance.companyAddress?.toJson(),
    };
