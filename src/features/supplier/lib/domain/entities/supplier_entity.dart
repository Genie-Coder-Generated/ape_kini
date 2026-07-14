import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:supplier/supplier.dart';

import 'package:common/domain/entities/address_entity.dart';

// Auto generate Supplier entity from json and to json
part 'supplier_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SupplierEntity extends Equatable {
  // todo! create your required fields

  final String? name;

  final String? companyName;

  final AddressEntity? companyAddress;

  const SupplierEntity({
    this.name,
    this.companyName,
    this.companyAddress,
  });

  SupplierEntity copyWith({
    String? name,
    String? companyName,
    AddressEntity? companyAddress,
  }) {
    return SupplierEntity(
      name: name ?? this.name,
      companyName: companyName ?? this.companyName,
      companyAddress: companyAddress ?? this.companyAddress,
    );
  }

  factory SupplierEntity.fromJson(Map<String, dynamic> json) =>
      _$SupplierEntityFromJson(json);

  Map<String, dynamic> toJson() => _$SupplierEntityToJson(this);

  @override
  List<Object?> get props => [
        name,
        companyName,
        companyAddress,
      ];
}
