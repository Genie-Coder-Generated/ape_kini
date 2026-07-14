import 'package:json_annotation/json_annotation.dart';
import 'package:delivery_item/domain/entities/delivery_item_entity.dart';
// import 'package:delivery_item/delivery_item.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate DeliveryItem entity from json and to json
part 'delivery_item_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class DeliveryItemModel extends DeliveryItemEntity {
  const DeliveryItemModel({
    super.orderId,
    super.orderItemId,
    super.id,
    super.deliveredQty,
    super.isReturn,
    super.product,
    super.selectedUnit,
  });

  factory DeliveryItemModel.fromJson(Map<String, dynamic> json) =>
      _$DeliveryItemModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$DeliveryItemModelToJson(this);
}
