import 'package:user/data/enums/user_type.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:user/user.dart';

import 'package:location_reader/location_reader.dart';

import 'package:common/domain/entities/address_entity.dart';

// Auto generate User entity from json and to json
part 'user_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class UserEntity extends Equatable {
  // todo! create your required fields

  final String? uid;

  final String? avatarUrl;

  final String? name;

  final String? preferredLanguage;

  final String? email;

  final String? mobile;

  @JsonKey(defaultValue: 0)
  final double? totalPurchases;

  @JsonKey(defaultValue: 0)
  final double? totalSales;

  @JsonKey(defaultValue: true)
  final bool? isActive;

  @JsonKey(defaultValue: true)
  final bool? isBlocked;

  // _fromJsonGeoFirePoint
  // _toJsonGeoPoint
  // @JsonKey(fromJson: JsonGeoFirePointConverterUtils.fromJsonGeoFirePoint, toJson: JsonGeoFirePointConverterUtils.toJsonGeoPoint)

  final LocationEntity? location;

  final DateTime? createdAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  final AddressEntity? address;

  final UserType? userType;

  const UserEntity({
    this.uid,
    this.avatarUrl,
    this.name,
    this.preferredLanguage,
    this.email,
    this.mobile,
    this.totalPurchases,
    this.totalSales,
    this.isActive,
    this.isBlocked,
    this.location,
    this.createdAt,
    this.updatedAt,
    this.address,
    this.userType,
  });

  UserEntity copyWith({
    String? uid,
    String? avatarUrl,
    String? name,
    String? preferredLanguage,
    String? email,
    String? mobile,
    double? totalPurchases,
    double? totalSales,
    bool? isActive,
    bool? isBlocked,
    LocationEntity? location,
    DateTime? createdAt,
    DateTime? updatedAt,
    AddressEntity? address,
    UserType? userType,
  }) {
    return UserEntity(
      uid: uid ?? this.uid,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      name: name ?? this.name,
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
      email: email ?? this.email,
      mobile: mobile ?? this.mobile,
      totalPurchases: totalPurchases ?? this.totalPurchases,
      totalSales: totalSales ?? this.totalSales,
      isActive: isActive ?? this.isActive,
      isBlocked: isBlocked ?? this.isBlocked,
      location: location ?? this.location,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      address: address ?? this.address,
      userType: userType ?? this.userType,
    );
  }

  UserEntity copyWithImageInfo({
    required UserEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      uid: fileResponseEntity?.fileName,
      avatarUrl: fileResponseEntity?.imgUrl,
    );
  }

  factory UserEntity.fromJson(Map<String, dynamic> json) =>
      _$UserEntityFromJson(json);

  Map<String, dynamic> toJson() => _$UserEntityToJson(this);

  @override
  List<Object?> get props => [
        uid,
        avatarUrl,
        name,
        preferredLanguage,
        email,
        mobile,
        totalPurchases,
        totalSales,
        isActive,
        isBlocked,
        location,
        createdAt,
        updatedAt,
        address,
        userType,
      ];
}
