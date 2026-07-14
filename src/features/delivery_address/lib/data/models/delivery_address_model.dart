import 'package:json_annotation/json_annotation.dart';
import 'package:delivery_address/domain/entities/delivery_address_entity.dart';
// import 'package:delivery_address/delivery_address.dart';

import 'package:location_reader/location_reader.dart';

import 'package:common/domain/entities/address_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate DeliveryAddress entity from json and to json
part 'delivery_address_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class DeliveryAddressModel extends DeliveryAddressEntity {
  const DeliveryAddressModel({
    super.id,
    super.label,
    super.location,
    super.address,
  });

  factory DeliveryAddressModel.fromJson(Map<String, dynamic> json) =>
      _$DeliveryAddressModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$DeliveryAddressModelToJson(this);

  // static GeoFirePoint? _fromJsonGeoFirePoint(Map<String, dynamic> json) =>
  //     Location.fromJsonGeoFirePoint(json);

  // static GeoPoint? _fromJsonGeoPoint(GeoPoint? geoPoint) => geoPoint;

  // static dynamic _toJsonGeoPoint(GeoFirePoint? point) => point?.data;
}
