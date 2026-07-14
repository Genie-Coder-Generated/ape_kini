import 'package:json_annotation/json_annotation.dart';
import 'package:common/domain/entities/address_entity.dart';
// import 'package:common/common.dart';

import 'package:location_reader/location_reader.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Common entity from json and to json
part 'address_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class AddressModel extends AddressEntity {
  const AddressModel({
    super.id,
    super.location,
    super.street,
    super.city,
    super.state,
    super.area,
    super.postalCode,
    super.country,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) =>
      _$AddressModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$AddressModelToJson(this);

  // static GeoFirePoint? _fromJsonGeoFirePoint(Map<String, dynamic> json) =>
  //     Location.fromJsonGeoFirePoint(json);

  // static GeoPoint? _fromJsonGeoPoint(GeoPoint? geoPoint) => geoPoint;

  // static dynamic _toJsonGeoPoint(GeoFirePoint? point) => point?.data;
}
