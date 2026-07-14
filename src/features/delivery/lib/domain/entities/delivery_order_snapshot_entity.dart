import 'package:order/data/enums/order_type.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:delivery/delivery.dart';

import 'package:delivery_address/domain/entities/delivery_address_entity.dart';

// Auto generate Delivery entity from json and to json
part 'delivery_order_snapshot_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class DeliveryOrderSnapshotEntity extends Equatable {
  // todo! create your required fields

  final String? orderId;

  @JsonKey(defaultValue: 0)
  final int? totalItems;

  @JsonKey(defaultValue: 0)
  final double? payableAmount;

  final DateTime? deliveredAt;

  final DeliveryAddressEntity? deliveryAddress;

  final OrderType? orderType;

  final String? customerName;

  final String? customerPhone;

  final String? deliveryNote;

  final String? proofOfDelivery;

  final String? customerSignature;

  const DeliveryOrderSnapshotEntity({
    this.orderId,
    this.totalItems,
    this.payableAmount,
    this.deliveredAt,
    this.deliveryAddress,
    this.orderType,
    this.customerName,
    this.customerPhone,
    this.deliveryNote,
    this.proofOfDelivery,
    this.customerSignature,
  });

  DeliveryOrderSnapshotEntity copyWith({
    String? orderId,
    int? totalItems,
    double? payableAmount,
    DateTime? deliveredAt,
    DeliveryAddressEntity? deliveryAddress,
    OrderType? orderType,
    String? customerName,
    String? customerPhone,
    String? deliveryNote,
    String? proofOfDelivery,
    String? customerSignature,
  }) {
    return DeliveryOrderSnapshotEntity(
      orderId: orderId ?? this.orderId,
      totalItems: totalItems ?? this.totalItems,
      payableAmount: payableAmount ?? this.payableAmount,
      deliveredAt: deliveredAt ?? this.deliveredAt,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      orderType: orderType ?? this.orderType,
      customerName: customerName ?? this.customerName,
      customerPhone: customerPhone ?? this.customerPhone,
      deliveryNote: deliveryNote ?? this.deliveryNote,
      proofOfDelivery: proofOfDelivery ?? this.proofOfDelivery,
      customerSignature: customerSignature ?? this.customerSignature,
    );
  }

  factory DeliveryOrderSnapshotEntity.fromJson(Map<String, dynamic> json) =>
      _$DeliveryOrderSnapshotEntityFromJson(json);

  Map<String, dynamic> toJson() => _$DeliveryOrderSnapshotEntityToJson(this);

  @override
  List<Object?> get props => [
        orderId,
        totalItems,
        payableAmount,
        deliveredAt,
        deliveryAddress,
        orderType,
        customerName,
        customerPhone,
        deliveryNote,
        proofOfDelivery,
        customerSignature,
      ];
}
