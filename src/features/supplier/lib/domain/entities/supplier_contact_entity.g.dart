// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplier_contact_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupplierContactEntity _$SupplierContactEntityFromJson(
  Map<String, dynamic> json,
) => SupplierContactEntity(
  contactPerson: json['contactPerson'] as String?,
  designation: json['designation'] as String?,
  email: json['email'] as String?,
  phone: json['phone'] as String?,
);

Map<String, dynamic> _$SupplierContactEntityToJson(
  SupplierContactEntity instance,
) => <String, dynamic>{
  'contactPerson': ?instance.contactPerson,
  'designation': ?instance.designation,
  'email': ?instance.email,
  'phone': ?instance.phone,
};
