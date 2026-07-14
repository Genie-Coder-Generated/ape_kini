import 'package:user/data/enums/gender.dart';

import 'package:customer/data/enums/customer_type.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:customer/customer.dart';

import 'package:common/domain/entities/address_entity.dart';

// Auto generate Customer entity from json and to json
part 'customer_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class CustomerEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  final String? imgUrl;

  final String? name;

  @JsonKey(defaultValue: 0)
  final double? totalDue;

  final String? email;

  final String? phoneNumber;

  @JsonKey(defaultValue: 0)
  final double? totalPaid;

  @JsonKey(defaultValue: 0)
  final double? totalPurchases;

  @JsonKey(defaultValue: 0)
  final double? permittedDueAmount;

  @JsonKey(defaultValue: 0)
  final int? loyaltyPoints;

  final DateTime? dateOfBirth;

  final DateTime? lastPurchaseDate;

  final DateTime? createdAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  final AddressEntity? address;

  final Gender? gender;

  final CustomerType? customerType;

  final String? notes;

  const CustomerEntity({
    this.id,
    this.imgUrl,
    this.name,
    this.totalDue,
    this.email,
    this.phoneNumber,
    this.totalPaid,
    this.totalPurchases,
    this.permittedDueAmount,
    this.loyaltyPoints,
    this.dateOfBirth,
    this.lastPurchaseDate,
    this.createdAt,
    this.updatedAt,
    this.address,
    this.gender,
    this.customerType,
    this.notes,
  });

  CustomerEntity copyWith({
    String? id,
    String? imgUrl,
    String? name,
    double? totalDue,
    String? email,
    String? phoneNumber,
    double? totalPaid,
    double? totalPurchases,
    double? permittedDueAmount,
    int? loyaltyPoints,
    DateTime? dateOfBirth,
    DateTime? lastPurchaseDate,
    DateTime? createdAt,
    DateTime? updatedAt,
    AddressEntity? address,
    Gender? gender,
    CustomerType? customerType,
    String? notes,
  }) {
    return CustomerEntity(
      id: id ?? this.id,
      imgUrl: imgUrl ?? this.imgUrl,
      name: name ?? this.name,
      totalDue: totalDue ?? this.totalDue,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      totalPaid: totalPaid ?? this.totalPaid,
      totalPurchases: totalPurchases ?? this.totalPurchases,
      permittedDueAmount: permittedDueAmount ?? this.permittedDueAmount,
      loyaltyPoints: loyaltyPoints ?? this.loyaltyPoints,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      lastPurchaseDate: lastPurchaseDate ?? this.lastPurchaseDate,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      address: address ?? this.address,
      gender: gender ?? this.gender,
      customerType: customerType ?? this.customerType,
      notes: notes ?? this.notes,
    );
  }

  CustomerEntity copyWithImageInfo({
    required CustomerEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      id: fileResponseEntity?.fileName,
      imgUrl: fileResponseEntity?.imgUrl,
    );
  }

  factory CustomerEntity.fromJson(Map<String, dynamic> json) =>
      _$CustomerEntityFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        imgUrl,
        name,
        totalDue,
        email,
        phoneNumber,
        totalPaid,
        totalPurchases,
        permittedDueAmount,
        loyaltyPoints,
        dateOfBirth,
        lastPurchaseDate,
        createdAt,
        updatedAt,
        address,
        gender,
        customerType,
        notes,
      ];
}
