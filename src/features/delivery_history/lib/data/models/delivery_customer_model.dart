import 'package:json_annotation/json_annotation.dart';
import 'package:delivery_history/domain/entities/delivery_customer_entity.dart';
// import 'package:delivery_history/delivery_history.dart';

import 'package:location_reader/location_reader.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate DeliveryHistory entity from json and to json
part 'delivery_customer_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class DeliveryCustomerModel extends DeliveryCustomerEntity {
  const DeliveryCustomerModel({
    super.customerId,
    super.name,
    super.phone,
    super.location,
    super.address,
  });

  factory DeliveryCustomerModel.fromJson(Map<String, dynamic> json) =>
      _$DeliveryCustomerModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$DeliveryCustomerModelToJson(this);

  // static GeoFirePoint? _fromJsonGeoFirePoint(Map<String, dynamic> json) =>
  //     Location.fromJsonGeoFirePoint(json);

  // static GeoPoint? _fromJsonGeoPoint(GeoPoint? geoPoint) => geoPoint;

  // static dynamic _toJsonGeoPoint(GeoFirePoint? point) => point?.data;
}
