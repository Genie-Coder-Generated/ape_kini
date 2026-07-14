// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery_customer_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeliveryCustomerModel _$DeliveryCustomerModelFromJson(
        Map<String, dynamic> json) =>
    DeliveryCustomerModel(
      customerId: json['customerId'] as String?,
      name: json['name'] as String?,
      phone: json['phone'] as String?,
      location: json['location'] == null
          ? null
          : LocationEntity.fromJson(
              json['location'] as Map<String, dynamic>,
            ),
      address: json['address'] as String?,
    );

Map<String, dynamic> _$DeliveryCustomerModelToJson(
  DeliveryCustomerModel instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('customerId', instance.customerId);

  writeNotNull('name', instance.name);

  writeNotNull('phone', instance.phone);

  writeNotNull('location', instance.location);

  writeNotNull('address', instance.address);

  return val;
}
