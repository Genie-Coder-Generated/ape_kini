import 'package:json_annotation/json_annotation.dart';
import 'package:delivery_history/domain/entities/delivery_item_entity.dart';
// import 'package:delivery_history/delivery_history.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate DeliveryHistory entity from json and to json
part 'delivery_item_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class DeliveryItemModel extends DeliveryItemEntity {
  const DeliveryItemModel({
    super.productId,
    super.productName,
    super.unit,
    super.quantity,
  });

  factory DeliveryItemModel.fromJson(Map<String, dynamic> json) =>
      _$DeliveryItemModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$DeliveryItemModelToJson(this);
}
