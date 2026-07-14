import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:shop/shop.dart';

// Auto generate Shop entity from json and to json
part 'public_address_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class PublicAddressEntity extends Equatable {
  // todo! create your required fields

  final String? area;

  final String? city;

  const PublicAddressEntity({
    this.area,
    this.city,
  });

  PublicAddressEntity copyWith({
    String? area,
    String? city,
  }) {
    return PublicAddressEntity(
      area: area ?? this.area,
      city: city ?? this.city,
    );
  }

  factory PublicAddressEntity.fromJson(Map<String, dynamic> json) =>
      _$PublicAddressEntityFromJson(json);

  Map<String, dynamic> toJson() => _$PublicAddressEntityToJson(this);

  @override
  List<Object?> get props => [
        area,
        city,
      ];
}
