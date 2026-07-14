// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rider_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RiderModel _$RiderModelFromJson(Map<String, dynamic> json) => RiderModel(
      id: json['id'] as String?,
      imgUrl: json['imgUrl'] as String?,
      name: json['name'] as String?,
      vehicleNumber: json['vehicleNumber'] as String?,
      phone: json['phone'] as String?,
      currentOrders: json['currentOrders'] as int?,
      completedDeliveries: json['completedDeliveries'] as int?,
      rating: json['rating'] as double?,
      isAvailable: json['isAvailable'] as bool?,
      cratedAt: json['cratedAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
      address: json['address'] == null
          ? null
          : AddressEntity.fromJson(
              json['address'] as Map<String, dynamic>,
            ),
      vehicleType: json['vehicleType'] as VehicleType?,
    );

Map<String, dynamic> _$RiderModelToJson(
  RiderModel instance,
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

  writeNotNull('vehicleNumber', instance.vehicleNumber);

  writeNotNull('phone', instance.phone);

  writeNotNull('currentOrders', instance.currentOrders);

  writeNotNull('completedDeliveries', instance.completedDeliveries);

  writeNotNull('rating', instance.rating);

  writeNotNull('isAvailable', instance.isAvailable);

  writeNotNull('cratedAt', instance.cratedAt);

  writeNotNull('updatedAt', instance.updatedAt);

  writeNotNull('address', instance.address);

  writeNotNull('vehicleType', instance.vehicleType);

  return val;
}
