import 'package:json_annotation/json_annotation.dart';
import 'package:shop/domain/entities/contact_entity.dart';
// import 'package:shop/shop.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Shop entity from json and to json
part 'contact_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ContactModel extends ContactEntity {
  const ContactModel({
    super.email,
    super.phone,
    super.websiteUrl,
  });

  factory ContactModel.fromJson(Map<String, dynamic> json) =>
      _$ContactModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ContactModelToJson(this);
}
