import 'package:payment_transaction/data/enums/payment_method.dart';

import 'package:payment/data/enums/payment_status.dart';

import 'package:order/data/enums/order_type.dart';

import 'package:order/data/enums/order_status.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:order/domain/entities/order_entity.dart';
// import 'package:order/order.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:delivery_address/domain/entities/delivery_address_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Order entity from json and to json
part 'order_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class OrderModel extends OrderEntity {
  const OrderModel({
    super.id,
    super.grandTotal,
    super.deliveryNote,
    super.deliveryPhone,
    super.subTotal,
    super.totalDiscount,
    super.totalVat,
    super.deliveryCharge,
    super.paidAmount,
    super.dueAmount,
    super.orderedAt,
    super.updatedAt,
    super.customer,
    super.deliveryAddress,
    super.paymentMethod,
    super.paymentStatus,
    super.orderType,
    super.orderStatus,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) =>
      _$OrderModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$OrderModelToJson(this);
}
