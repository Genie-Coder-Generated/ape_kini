import 'package:payment_transaction/data/enums/payment_method.dart';

import 'package:payment/data/enums/payment_status.dart';

import 'package:order/data/enums/order_type.dart';

import 'package:order/data/enums/order_status.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:order/order.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:delivery_address/domain/entities/delivery_address_entity.dart';

// Auto generate Order entity from json and to json
part 'order_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class OrderEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  @JsonKey(defaultValue: 0)
  final double? grandTotal;

  final String? deliveryNote;

  final String? deliveryPhone;

  @JsonKey(defaultValue: 0)
  final double? subTotal;

  @JsonKey(defaultValue: 0)
  final double? totalDiscount;

  @JsonKey(defaultValue: 0)
  final double? totalVat;

  @JsonKey(defaultValue: 0)
  final double? deliveryCharge;

  @JsonKey(defaultValue: 0)
  final double? paidAmount;

  @JsonKey(defaultValue: 0)
  final double? dueAmount;

  final DateTime? orderedAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  final ProfileEntity? customer;

  final DeliveryAddressEntity? deliveryAddress;

  final PaymentMethod? paymentMethod;

  final PaymentStatus? paymentStatus;

  final OrderType? orderType;

  final OrderStatus? orderStatus;

  const OrderEntity({
    this.id,
    this.grandTotal,
    this.deliveryNote,
    this.deliveryPhone,
    this.subTotal,
    this.totalDiscount,
    this.totalVat,
    this.deliveryCharge,
    this.paidAmount,
    this.dueAmount,
    this.orderedAt,
    this.updatedAt,
    this.customer,
    this.deliveryAddress,
    this.paymentMethod,
    this.paymentStatus,
    this.orderType,
    this.orderStatus,
  });

  OrderEntity copyWith({
    String? id,
    double? grandTotal,
    String? deliveryNote,
    String? deliveryPhone,
    double? subTotal,
    double? totalDiscount,
    double? totalVat,
    double? deliveryCharge,
    double? paidAmount,
    double? dueAmount,
    DateTime? orderedAt,
    DateTime? updatedAt,
    ProfileEntity? customer,
    DeliveryAddressEntity? deliveryAddress,
    PaymentMethod? paymentMethod,
    PaymentStatus? paymentStatus,
    OrderType? orderType,
    OrderStatus? orderStatus,
  }) {
    return OrderEntity(
      id: id ?? this.id,
      grandTotal: grandTotal ?? this.grandTotal,
      deliveryNote: deliveryNote ?? this.deliveryNote,
      deliveryPhone: deliveryPhone ?? this.deliveryPhone,
      subTotal: subTotal ?? this.subTotal,
      totalDiscount: totalDiscount ?? this.totalDiscount,
      totalVat: totalVat ?? this.totalVat,
      deliveryCharge: deliveryCharge ?? this.deliveryCharge,
      paidAmount: paidAmount ?? this.paidAmount,
      dueAmount: dueAmount ?? this.dueAmount,
      orderedAt: orderedAt ?? this.orderedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      customer: customer ?? this.customer,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      orderType: orderType ?? this.orderType,
      orderStatus: orderStatus ?? this.orderStatus,
    );
  }

  factory OrderEntity.fromJson(Map<String, dynamic> json) =>
      _$OrderEntityFromJson(json);

  Map<String, dynamic> toJson() => _$OrderEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        grandTotal,
        deliveryNote,
        deliveryPhone,
        subTotal,
        totalDiscount,
        totalVat,
        deliveryCharge,
        paidAmount,
        dueAmount,
        orderedAt,
        updatedAt,
        customer,
        deliveryAddress,
        paymentMethod,
        paymentStatus,
        orderType,
        orderStatus,
      ];
}
