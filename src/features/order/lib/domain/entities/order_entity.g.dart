// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderEntity _$OrderEntityFromJson(
  Map<String, dynamic> json,
) =>
    OrderEntity(
      id: json['id'] as String?,
      grandTotal: json['grandTotal'] as double?,
      deliveryNote: json['deliveryNote'] as String?,
      deliveryPhone: json['deliveryPhone'] as String?,
      subTotal: json['subTotal'] as double?,
      totalDiscount: json['totalDiscount'] as double?,
      totalVat: json['totalVat'] as double?,
      deliveryCharge: json['deliveryCharge'] as double?,
      paidAmount: json['paidAmount'] as double?,
      dueAmount: json['dueAmount'] as double?,
      orderedAt: json['orderedAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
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
      paymentStatus: json['paymentStatus'] as PaymentStatus?,
      orderType: json['orderType'] as OrderType?,
      orderStatus: json['orderStatus'] as OrderStatus?,
    );

Map<String, dynamic> _$OrderEntityToJson(
  OrderEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);

  writeNotNull('grandTotal', instance.grandTotal);

  writeNotNull('deliveryNote', instance.deliveryNote);

  writeNotNull('deliveryPhone', instance.deliveryPhone);

  writeNotNull('subTotal', instance.subTotal);

  writeNotNull('totalDiscount', instance.totalDiscount);

  writeNotNull('totalVat', instance.totalVat);

  writeNotNull('deliveryCharge', instance.deliveryCharge);

  writeNotNull('paidAmount', instance.paidAmount);

  writeNotNull('dueAmount', instance.dueAmount);

  writeNotNull('orderedAt', instance.orderedAt);

  writeNotNull('updatedAt', instance.updatedAt);

  writeNotNull('customer', instance.customer);

  writeNotNull('deliveryAddress', instance.deliveryAddress);

  writeNotNull('paymentMethod', instance.paymentMethod);

  writeNotNull('paymentStatus', instance.paymentStatus);

  writeNotNull('orderType', instance.orderType);

  writeNotNull('orderStatus', instance.orderStatus);

  return val;
}
