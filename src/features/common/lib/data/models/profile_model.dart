import 'package:json_annotation/json_annotation.dart';
import 'package:common/domain/entities/profile_entity.dart';
// import 'package:common/common.dart';

import 'package:common/domain/entities/address_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Common entity from json and to json
part 'profile_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ProfileModel extends ProfileEntity {
  const ProfileModel({
    super.id,
    super.imgUrl,
    super.name,
    super.phone,
    super.address,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ProfileModelToJson(this);
}
