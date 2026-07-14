// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeliveryEntity _$DeliveryEntityFromJson(
  Map<String, dynamic> json,
) =>
    DeliveryEntity(
      id: json['id'] as String?,
      proofOfDeliveryImgUrl: json['proofOfDeliveryImgUrl'] as String?,
      customerSignatureImgUrl: json['customerSignatureImgUrl'] as String?,
      deliveryFee: json['deliveryFee'] as double?,
      riderCommission: json['riderCommission'] as double?,
      totalPrice: json['totalPrice'] as double?,
      assignedAt: json['assignedAt'] as DateTime?,
      pickedAt: json['pickedAt'] as DateTime?,
      completedAt: json['completedAt'] as DateTime?,
      rider: json['rider'] == null
          ? null
          : ProfileEntity.fromJson(
              json['rider'] as Map<String, dynamic>,
            ),
      deliveredByType: json['deliveredByType'] as DeliveredByType?,
      deliveryStatus: json['deliveryStatus'] as DeliveryStatus?,
      deliveryNotes: json['deliveryNotes'] as String?,
    );

Map<String, dynamic> _$DeliveryEntityToJson(
  DeliveryEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);

  writeNotNull('proofOfDeliveryImgUrl', instance.proofOfDeliveryImgUrl);

  writeNotNull('customerSignatureImgUrl', instance.customerSignatureImgUrl);

  writeNotNull('deliveryFee', instance.deliveryFee);

  writeNotNull('riderCommission', instance.riderCommission);

  writeNotNull('totalPrice', instance.totalPrice);

  writeNotNull('assignedAt', instance.assignedAt);

  writeNotNull('pickedAt', instance.pickedAt);

  writeNotNull('completedAt', instance.completedAt);

  writeNotNull('rider', instance.rider);

  writeNotNull('deliveredByType', instance.deliveredByType);

  writeNotNull('deliveryStatus', instance.deliveryStatus);

  writeNotNull('deliveryNotes', instance.deliveryNotes);

  return val;
}
