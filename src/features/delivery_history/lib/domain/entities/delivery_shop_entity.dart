import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:delivery_history/delivery_history.dart';

import 'package:location_reader/location_reader.dart';

// Auto generate DeliveryHistory entity from json and to json
part 'delivery_shop_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class DeliveryShopEntity extends Equatable {
  // todo! create your required fields

  final String? shopId;

  final String? name;

  final String? phone;

  // _fromJsonGeoFirePoint
  // _toJsonGeoPoint
  // @JsonKey(fromJson: JsonGeoFirePointConverterUtils.fromJsonGeoFirePoint, toJson: JsonGeoFirePointConverterUtils.toJsonGeoPoint)

  final LocationEntity? location;

  final String? address;

  const DeliveryShopEntity({
    this.shopId,
    this.name,
    this.phone,
    this.location,
    this.address,
  });

  DeliveryShopEntity copyWith({
    String? shopId,
    String? name,
    String? phone,
    LocationEntity? location,
    String? address,
  }) {
    return DeliveryShopEntity(
      shopId: shopId ?? this.shopId,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      location: location ?? this.location,
      address: address ?? this.address,
    );
  }

  factory DeliveryShopEntity.fromJson(Map<String, dynamic> json) =>
      _$DeliveryShopEntityFromJson(json);

  Map<String, dynamic> toJson() => _$DeliveryShopEntityToJson(this);

  @override
  List<Object?> get props => [
        shopId,
        name,
        phone,
        location,
        address,
      ];
}
