import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:admin/admin.dart';

import 'package:common/domain/entities/address_entity.dart';

// Auto generate Admin entity from json and to json
part 'admin_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class AdminEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  final String? imgUrl;

  final String? name;

  final String? phone;

  @JsonKey(defaultValue: true)
  final bool? isAvailable;

  final DateTime? cratedAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  final AddressEntity? address;

  const AdminEntity({
    this.id,
    this.imgUrl,
    this.name,
    this.phone,
    this.isAvailable,
    this.cratedAt,
    this.updatedAt,
    this.address,
  });

  AdminEntity copyWith({
    String? id,
    String? imgUrl,
    String? name,
    String? phone,
    bool? isAvailable,
    DateTime? cratedAt,
    DateTime? updatedAt,
    AddressEntity? address,
  }) {
    return AdminEntity(
      id: id ?? this.id,
      imgUrl: imgUrl ?? this.imgUrl,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      isAvailable: isAvailable ?? this.isAvailable,
      cratedAt: cratedAt ?? this.cratedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      address: address ?? this.address,
    );
  }

  AdminEntity copyWithImageInfo({
    required AdminEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      id: fileResponseEntity?.fileName,
      imgUrl: fileResponseEntity?.imgUrl,
    );
  }

  factory AdminEntity.fromJson(Map<String, dynamic> json) =>
      _$AdminEntityFromJson(json);

  Map<String, dynamic> toJson() => _$AdminEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        imgUrl,
        name,
        phone,
        isAvailable,
        cratedAt,
        updatedAt,
        address,
      ];
}
