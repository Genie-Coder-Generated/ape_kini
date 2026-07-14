import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:delivery_history/delivery_history.dart';

// Auto generate DeliveryHistory entity from json and to json
part 'delivery_item_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class DeliveryItemEntity extends Equatable {
  // todo! create your required fields

  final String? productId;

  final String? productName;

  final String? unit;

  @JsonKey(defaultValue: 0)
  final int? quantity;

  const DeliveryItemEntity({
    this.productId,
    this.productName,
    this.unit,
    this.quantity,
  });

  DeliveryItemEntity copyWith({
    String? productId,
    String? productName,
    String? unit,
    int? quantity,
  }) {
    return DeliveryItemEntity(
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      unit: unit ?? this.unit,
      quantity: quantity ?? this.quantity,
    );
  }

  factory DeliveryItemEntity.fromJson(Map<String, dynamic> json) =>
      _$DeliveryItemEntityFromJson(json);

  Map<String, dynamic> toJson() => _$DeliveryItemEntityToJson(this);

  @override
  List<Object?> get props => [
        productId,
        productName,
        unit,
        quantity,
      ];
}
