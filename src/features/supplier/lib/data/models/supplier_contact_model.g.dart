// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplier_contact_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupplierContactModel _$SupplierContactModelFromJson(
  Map<String, dynamic> json,
) => SupplierContactModel(
  contactPerson: json['contactPerson'] as String?,
  designation: json['designation'] as String?,
  email: json['email'] as String?,
  phone: json['phone'] as String?,
);

Map<String, dynamic> _$SupplierContactModelToJson(
  SupplierContactModel instance,
) => <String, dynamic>{
  'contactPerson': ?instance.contactPerson,
  'designation': ?instance.designation,
  'email': ?instance.email,
  'phone': ?instance.phone,
};
