// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerEntity _$CustomerEntityFromJson(
  Map<String, dynamic> json,
) =>
    CustomerEntity(
      id: json['id'] as String?,
      imgUrl: json['imgUrl'] as String?,
      name: json['name'] as String?,
      totalDue: json['totalDue'] as double?,
      email: json['email'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      totalPaid: json['totalPaid'] as double?,
      totalPurchases: json['totalPurchases'] as double?,
      permittedDueAmount: json['permittedDueAmount'] as double?,
      loyaltyPoints: json['loyaltyPoints'] as int?,
      dateOfBirth: json['dateOfBirth'] as DateTime?,
      lastPurchaseDate: json['lastPurchaseDate'] as DateTime?,
      createdAt: json['createdAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
      address: json['address'] == null
          ? null
          : AddressEntity.fromJson(
              json['address'] as Map<String, dynamic>,
            ),
      gender: json['gender'] as Gender?,
      customerType: json['customerType'] as CustomerType?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$CustomerEntityToJson(
  CustomerEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);

  writeNotNull('imgUrl', instance.imgUrl);

  writeNotNull('name', instance.name);

  writeNotNull('totalDue', instance.totalDue);

  writeNotNull('email', instance.email);

  writeNotNull('phoneNumber', instance.phoneNumber);

  writeNotNull('totalPaid', instance.totalPaid);

  writeNotNull('totalPurchases', instance.totalPurchases);

  writeNotNull('permittedDueAmount', instance.permittedDueAmount);

  writeNotNull('loyaltyPoints', instance.loyaltyPoints);

  writeNotNull('dateOfBirth', instance.dateOfBirth);

  writeNotNull('lastPurchaseDate', instance.lastPurchaseDate);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('updatedAt', instance.updatedAt);

  writeNotNull('address', instance.address);

  writeNotNull('gender', instance.gender);

  writeNotNull('customerType', instance.customerType);

  writeNotNull('notes', instance.notes);

  return val;
}
