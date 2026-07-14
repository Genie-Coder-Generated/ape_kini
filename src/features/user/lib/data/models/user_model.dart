import 'package:user/data/enums/user_type.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:user/domain/entities/user_entity.dart';
// import 'package:user/user.dart';

import 'package:location_reader/location_reader.dart';

import 'package:common/domain/entities/address_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate User entity from json and to json
part 'user_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class UserModel extends UserEntity {
  const UserModel({
    super.uid,
    super.avatarUrl,
    super.name,
    super.preferredLanguage,
    super.email,
    super.mobile,
    super.totalPurchases,
    super.totalSales,
    super.isActive,
    super.isBlocked,
    super.location,
    super.createdAt,
    super.updatedAt,
    super.address,
    super.userType,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  // static GeoFirePoint? _fromJsonGeoFirePoint(Map<String, dynamic> json) =>
  //     Location.fromJsonGeoFirePoint(json);

  // static GeoPoint? _fromJsonGeoPoint(GeoPoint? geoPoint) => geoPoint;

  // static dynamic _toJsonGeoPoint(GeoFirePoint? point) => point?.data;
}
