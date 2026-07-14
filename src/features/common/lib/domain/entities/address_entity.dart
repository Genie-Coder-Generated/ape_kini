import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:common/common.dart';

import 'package:location_reader/location_reader.dart';

// Auto generate Common entity from json and to json
part 'address_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class AddressEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  // _fromJsonGeoFirePoint
  // _toJsonGeoPoint
  // @JsonKey(fromJson: JsonGeoFirePointConverterUtils.fromJsonGeoFirePoint, toJson: JsonGeoFirePointConverterUtils.toJsonGeoPoint)

  final LocationEntity? location;

  final String? street;

  final String? city;

  final String? state;

  final String? area;

  final String? postalCode;

  final String? country;

  const AddressEntity({
    this.id,
    this.location,
    this.street,
    this.city,
    this.state,
    this.area,
    this.postalCode,
    this.country,
  });

  AddressEntity copyWith({
    String? id,
    LocationEntity? location,
    String? street,
    String? city,
    String? state,
    String? area,
    String? postalCode,
    String? country,
  }) {
    return AddressEntity(
      id: id ?? this.id,
      location: location ?? this.location,
      street: street ?? this.street,
      city: city ?? this.city,
      state: state ?? this.state,
      area: area ?? this.area,
      postalCode: postalCode ?? this.postalCode,
      country: country ?? this.country,
    );
  }

  factory AddressEntity.fromJson(Map<String, dynamic> json) =>
      _$AddressEntityFromJson(json);

  Map<String, dynamic> toJson() => _$AddressEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        location,
        street,
        city,
        state,
        area,
        postalCode,
        country,
      ];
}
