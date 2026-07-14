import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:shop/shop.dart';

// Auto generate Shop entity from json and to json
part 'contact_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ContactEntity extends Equatable {
  // todo! create your required fields

  final String? email;

  final String? phone;

  final String? websiteUrl;

  const ContactEntity({
    this.email,
    this.phone,
    this.websiteUrl,
  });

  ContactEntity copyWith({
    String? email,
    String? phone,
    String? websiteUrl,
  }) {
    return ContactEntity(
      email: email ?? this.email,
      phone: phone ?? this.phone,
      websiteUrl: websiteUrl ?? this.websiteUrl,
    );
  }

  factory ContactEntity.fromJson(Map<String, dynamic> json) =>
      _$ContactEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ContactEntityToJson(this);

  @override
  List<Object?> get props => [
        email,
        phone,
        websiteUrl,
      ];
}
