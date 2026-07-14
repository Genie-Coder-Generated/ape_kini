import 'package:payment_transaction/data/enums/payment_method.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:cart/domain/entities/cart_entity.dart';
// import 'package:cart/cart.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:delivery_address/domain/entities/delivery_address_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Cart entity from json and to json
part 'cart_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class CartModel extends CartEntity {
  const CartModel({
    super.id,
    super.grandTotal,
    super.subTotal,
    super.discountTotal,
    super.vatTotal,
    super.deliveryCharge,
    super.createdAt,
    super.updatedAt,
    super.shop,
    super.customer,
    super.deliveryAddress,
    super.paymentMethod,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) =>
      _$CartModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$CartModelToJson(this);
}
