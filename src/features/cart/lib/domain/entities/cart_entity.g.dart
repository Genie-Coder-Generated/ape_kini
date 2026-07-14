// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CartEntity _$CartEntityFromJson(
  Map<String, dynamic> json,
) =>
    CartEntity(
      id: json['id'] as String?,
      grandTotal: json['grandTotal'] as double?,
      subTotal: json['subTotal'] as double?,
      discountTotal: json['discountTotal'] as double?,
      vatTotal: json['vatTotal'] as double?,
      deliveryCharge: json['deliveryCharge'] as double?,
      createdAt: json['createdAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
      shop: json['shop'] == null
          ? null
          : ProfileEntity.fromJson(
              json['shop'] as Map<String, dynamic>,
            ),
      customer: json['customer'] == null
          ? null
          : ProfileEntity.fromJson(
              json['customer'] as Map<String, dynamic>,
            ),
      deliveryAddress: json['deliveryAddress'] == null
          ? null
          : DeliveryAddressEntity.fromJson(
              json['deliveryAddress'] as Map<String, dynamic>,
            ),
      paymentMethod: json['paymentMethod'] as PaymentMethod?,
    );

Map<String, dynamic> _$CartEntityToJson(
  CartEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);

  writeNotNull('grandTotal', instance.grandTotal);

  writeNotNull('subTotal', instance.subTotal);

  writeNotNull('discountTotal', instance.discountTotal);

  writeNotNull('vatTotal', instance.vatTotal);

  writeNotNull('deliveryCharge', instance.deliveryCharge);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('updatedAt', instance.updatedAt);

  writeNotNull('shop', instance.shop);

  writeNotNull('customer', instance.customer);

  writeNotNull('deliveryAddress', instance.deliveryAddress);

  writeNotNull('paymentMethod', instance.paymentMethod);

  return val;
}
