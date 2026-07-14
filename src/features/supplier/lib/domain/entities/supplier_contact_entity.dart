import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:supplier/supplier.dart';

// Auto generate Supplier entity from json and to json
part 'supplier_contact_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SupplierContactEntity extends Equatable {
  // todo! create your required fields

  final String? contactPerson;

  final String? designation;

  final String? email;

  final String? phone;

  const SupplierContactEntity({
    this.contactPerson,
    this.designation,
    this.email,
    this.phone,
  });

  SupplierContactEntity copyWith({
    String? contactPerson,
    String? designation,
    String? email,
    String? phone,
  }) {
    return SupplierContactEntity(
      contactPerson: contactPerson ?? this.contactPerson,
      designation: designation ?? this.designation,
      email: email ?? this.email,
      phone: phone ?? this.phone,
    );
  }

  factory SupplierContactEntity.fromJson(Map<String, dynamic> json) =>
      _$SupplierContactEntityFromJson(json);

  Map<String, dynamic> toJson() => _$SupplierContactEntityToJson(this);

  @override
  List<Object?> get props => [
        contactPerson,
        designation,
        email,
        phone,
      ];
}
