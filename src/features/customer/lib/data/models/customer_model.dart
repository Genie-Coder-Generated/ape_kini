import 'package:user/data/enums/gender.dart';

import 'package:customer/data/enums/customer_type.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:customer/domain/entities/customer_entity.dart';
// import 'package:customer/customer.dart';

import 'package:common/domain/entities/address_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Customer entity from json and to json
part 'customer_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class CustomerModel extends CustomerEntity {
  const CustomerModel({
    super.id,
    super.imgUrl,
    super.name,
    super.totalDue,
    super.email,
    super.phoneNumber,
    super.totalPaid,
    super.totalPurchases,
    super.permittedDueAmount,
    super.loyaltyPoints,
    super.dateOfBirth,
    super.lastPurchaseDate,
    super.createdAt,
    super.updatedAt,
    super.address,
    super.gender,
    super.customerType,
    super.notes,
  });

  factory CustomerModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$CustomerModelToJson(this);
}
