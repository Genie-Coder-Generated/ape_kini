import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:delivery_item/delivery_item.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

// Auto generate DeliveryItem entity from json and to json
part 'delivery_item_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class DeliveryItemEntity extends Equatable {
  // todo! create your required fields

  final String? orderId;

  final String? orderItemId;

  final String? id;

  @JsonKey(defaultValue: 0)
  final double? deliveredQty;

  @JsonKey(defaultValue: true)
  final bool? isReturn;

  final ProfileEntity? product;

  final SellingUnitEntity? selectedUnit;

  const DeliveryItemEntity({
    this.orderId,
    this.orderItemId,
    this.id,
    this.deliveredQty,
    this.isReturn,
    this.product,
    this.selectedUnit,
  });

  DeliveryItemEntity copyWith({
    String? orderId,
    String? orderItemId,
    String? id,
    double? deliveredQty,
    bool? isReturn,
    ProfileEntity? product,
    SellingUnitEntity? selectedUnit,
  }) {
    return DeliveryItemEntity(
      orderId: orderId ?? this.orderId,
      orderItemId: orderItemId ?? this.orderItemId,
      id: id ?? this.id,
      deliveredQty: deliveredQty ?? this.deliveredQty,
      isReturn: isReturn ?? this.isReturn,
      product: product ?? this.product,
      selectedUnit: selectedUnit ?? this.selectedUnit,
    );
  }

  factory DeliveryItemEntity.fromJson(Map<String, dynamic> json) =>
      _$DeliveryItemEntityFromJson(json);

  Map<String, dynamic> toJson() => _$DeliveryItemEntityToJson(this);

  @override
  List<Object?> get props => [
        orderId,
        orderItemId,
        id,
        deliveredQty,
        isReturn,
        product,
        selectedUnit,
      ];
}
