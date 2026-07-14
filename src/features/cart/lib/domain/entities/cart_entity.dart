import 'package:payment_transaction/data/enums/payment_method.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:cart/cart.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:delivery_address/domain/entities/delivery_address_entity.dart';

// Auto generate Cart entity from json and to json
part 'cart_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class CartEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  @JsonKey(defaultValue: 0)
  final double? grandTotal;

  @JsonKey(defaultValue: 0)
  final double? subTotal;

  @JsonKey(defaultValue: 0)
  final double? discountTotal;

  @JsonKey(defaultValue: 0)
  final double? vatTotal;

  @JsonKey(defaultValue: 0)
  final double? deliveryCharge;

  final DateTime? createdAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  final ProfileEntity? shop;

  final ProfileEntity? customer;

  final DeliveryAddressEntity? deliveryAddress;

  final PaymentMethod? paymentMethod;

  const CartEntity({
    this.id,
    this.grandTotal,
    this.subTotal,
    this.discountTotal,
    this.vatTotal,
    this.deliveryCharge,
    this.createdAt,
    this.updatedAt,
    this.shop,
    this.customer,
    this.deliveryAddress,
    this.paymentMethod,
  });

  CartEntity copyWith({
    String? id,
    double? grandTotal,
    double? subTotal,
    double? discountTotal,
    double? vatTotal,
    double? deliveryCharge,
    DateTime? createdAt,
    DateTime? updatedAt,
    ProfileEntity? shop,
    ProfileEntity? customer,
    DeliveryAddressEntity? deliveryAddress,
    PaymentMethod? paymentMethod,
  }) {
    return CartEntity(
      id: id ?? this.id,
      grandTotal: grandTotal ?? this.grandTotal,
      subTotal: subTotal ?? this.subTotal,
      discountTotal: discountTotal ?? this.discountTotal,
      vatTotal: vatTotal ?? this.vatTotal,
      deliveryCharge: deliveryCharge ?? this.deliveryCharge,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      shop: shop ?? this.shop,
      customer: customer ?? this.customer,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      paymentMethod: paymentMethod ?? this.paymentMethod,
    );
  }

  factory CartEntity.fromJson(Map<String, dynamic> json) =>
      _$CartEntityFromJson(json);

  Map<String, dynamic> toJson() => _$CartEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        grandTotal,
        subTotal,
        discountTotal,
        vatTotal,
        deliveryCharge,
        createdAt,
        updatedAt,
        shop,
        customer,
        deliveryAddress,
        paymentMethod,
      ];
}
