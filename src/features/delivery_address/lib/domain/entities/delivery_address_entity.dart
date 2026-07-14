import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:delivery_address/delivery_address.dart';

import 'package:location_reader/location_reader.dart';

import 'package:common/domain/entities/address_entity.dart';

// Auto generate DeliveryAddress entity from json and to json
part 'delivery_address_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class DeliveryAddressEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  final String? label;

  // _fromJsonGeoFirePoint
  // _toJsonGeoPoint
  // @JsonKey(fromJson: JsonGeoFirePointConverterUtils.fromJsonGeoFirePoint, toJson: JsonGeoFirePointConverterUtils.toJsonGeoPoint)

  final LocationEntity? location;

  final AddressEntity? address;

  const DeliveryAddressEntity({
    this.id,
    this.label,
    this.location,
    this.address,
  });

  DeliveryAddressEntity copyWith({
    String? id,
    String? label,
    LocationEntity? location,
    AddressEntity? address,
  }) {
    return DeliveryAddressEntity(
      id: id ?? this.id,
      label: label ?? this.label,
      location: location ?? this.location,
      address: address ?? this.address,
    );
  }

  factory DeliveryAddressEntity.fromJson(Map<String, dynamic> json) =>
      _$DeliveryAddressEntityFromJson(json);

  Map<String, dynamic> toJson() => _$DeliveryAddressEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        label,
        location,
        address,
      ];
}
