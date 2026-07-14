import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:delivery_history/delivery_history.dart';

import 'package:location_reader/location_reader.dart';

// Auto generate DeliveryHistory entity from json and to json
part 'delivery_customer_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class DeliveryCustomerEntity extends Equatable {
  // todo! create your required fields

  final String? customerId;

  final String? name;

  final String? phone;

  // _fromJsonGeoFirePoint
  // _toJsonGeoPoint
  // @JsonKey(fromJson: JsonGeoFirePointConverterUtils.fromJsonGeoFirePoint, toJson: JsonGeoFirePointConverterUtils.toJsonGeoPoint)

  final LocationEntity? location;

  final String? address;

  const DeliveryCustomerEntity({
    this.customerId,
    this.name,
    this.phone,
    this.location,
    this.address,
  });

  DeliveryCustomerEntity copyWith({
    String? customerId,
    String? name,
    String? phone,
    LocationEntity? location,
    String? address,
  }) {
    return DeliveryCustomerEntity(
      customerId: customerId ?? this.customerId,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      location: location ?? this.location,
      address: address ?? this.address,
    );
  }

  factory DeliveryCustomerEntity.fromJson(Map<String, dynamic> json) =>
      _$DeliveryCustomerEntityFromJson(json);

  Map<String, dynamic> toJson() => _$DeliveryCustomerEntityToJson(this);

  @override
  List<Object?> get props => [
        customerId,
        name,
        phone,
        location,
        address,
      ];
}
