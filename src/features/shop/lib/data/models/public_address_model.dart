import 'package:json_annotation/json_annotation.dart';
import 'package:shop/domain/entities/public_address_entity.dart';
// import 'package:shop/shop.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Shop entity from json and to json
part 'public_address_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class PublicAddressModel extends PublicAddressEntity {
  const PublicAddressModel({
    super.area,
    super.city,
  });

  factory PublicAddressModel.fromJson(Map<String, dynamic> json) =>
      _$PublicAddressModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$PublicAddressModelToJson(this);
}
