import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:common/common.dart';

import 'package:common/domain/entities/address_entity.dart';

// Auto generate Common entity from json and to json
part 'profile_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ProfileEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  final String? imgUrl;

  final String? name;

  final String? phone;

  final AddressEntity? address;

  const ProfileEntity({
    this.id,
    this.imgUrl,
    this.name,
    this.phone,
    this.address,
  });

  ProfileEntity copyWith({
    String? id,
    String? imgUrl,
    String? name,
    String? phone,
    AddressEntity? address,
  }) {
    return ProfileEntity(
      id: id ?? this.id,
      imgUrl: imgUrl ?? this.imgUrl,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      address: address ?? this.address,
    );
  }

  ProfileEntity copyWithImageInfo({
    required ProfileEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      id: fileResponseEntity?.fileName,
      imgUrl: fileResponseEntity?.imgUrl,
    );
  }

  factory ProfileEntity.fromJson(Map<String, dynamic> json) =>
      _$ProfileEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        imgUrl,
        name,
        phone,
        address,
      ];
}
