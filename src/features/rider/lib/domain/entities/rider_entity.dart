import 'package:rider/data/enums/vehicle_type.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:rider/rider.dart';

import 'package:common/domain/entities/address_entity.dart';

// Auto generate Rider entity from json and to json
part 'rider_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class RiderEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  final String? imgUrl;

  final String? name;

  final String? vehicleNumber;

  final String? phone;

  @JsonKey(defaultValue: 0)
  final int? currentOrders;

  @JsonKey(defaultValue: 0)
  final int? completedDeliveries;

  @JsonKey(defaultValue: 0)
  final double? rating;

  @JsonKey(defaultValue: true)
  final bool? isAvailable;

  final DateTime? cratedAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  final AddressEntity? address;

  final VehicleType? vehicleType;

  const RiderEntity({
    this.id,
    this.imgUrl,
    this.name,
    this.vehicleNumber,
    this.phone,
    this.currentOrders,
    this.completedDeliveries,
    this.rating,
    this.isAvailable,
    this.cratedAt,
    this.updatedAt,
    this.address,
    this.vehicleType,
  });

  RiderEntity copyWith({
    String? id,
    String? imgUrl,
    String? name,
    String? vehicleNumber,
    String? phone,
    int? currentOrders,
    int? completedDeliveries,
    double? rating,
    bool? isAvailable,
    DateTime? cratedAt,
    DateTime? updatedAt,
    AddressEntity? address,
    VehicleType? vehicleType,
  }) {
    return RiderEntity(
      id: id ?? this.id,
      imgUrl: imgUrl ?? this.imgUrl,
      name: name ?? this.name,
      vehicleNumber: vehicleNumber ?? this.vehicleNumber,
      phone: phone ?? this.phone,
      currentOrders: currentOrders ?? this.currentOrders,
      completedDeliveries: completedDeliveries ?? this.completedDeliveries,
      rating: rating ?? this.rating,
      isAvailable: isAvailable ?? this.isAvailable,
      cratedAt: cratedAt ?? this.cratedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      address: address ?? this.address,
      vehicleType: vehicleType ?? this.vehicleType,
    );
  }

  RiderEntity copyWithImageInfo({
    required RiderEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      id: fileResponseEntity?.fileName,
      imgUrl: fileResponseEntity?.imgUrl,
    );
  }

  factory RiderEntity.fromJson(Map<String, dynamic> json) =>
      _$RiderEntityFromJson(json);

  Map<String, dynamic> toJson() => _$RiderEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        imgUrl,
        name,
        vehicleNumber,
        phone,
        currentOrders,
        completedDeliveries,
        rating,
        isAvailable,
        cratedAt,
        updatedAt,
        address,
        vehicleType,
      ];
}
