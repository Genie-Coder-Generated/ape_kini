import 'package:json_annotation/json_annotation.dart';
import 'package:shop/domain/entities/contact_visibility_entity.dart';
// import 'package:shop/shop.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Shop entity from json and to json
part 'contact_visibility_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ContactVisibilityModel extends ContactVisibilityEntity {
  const ContactVisibilityModel({
    super.showPhone,
    super.showEmail,
  });

  factory ContactVisibilityModel.fromJson(Map<String, dynamic> json) =>
      _$ContactVisibilityModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ContactVisibilityModelToJson(this);
}
