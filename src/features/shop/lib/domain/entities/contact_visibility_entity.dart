import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:shop/shop.dart';

// Auto generate Shop entity from json and to json
part 'contact_visibility_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ContactVisibilityEntity extends Equatable {
  // todo! create your required fields

  @JsonKey(defaultValue: true)
  final bool? showPhone;

  @JsonKey(defaultValue: true)
  final bool? showEmail;

  const ContactVisibilityEntity({
    this.showPhone,
    this.showEmail,
  });

  ContactVisibilityEntity copyWith({
    bool? showPhone,
    bool? showEmail,
  }) {
    return ContactVisibilityEntity(
      showPhone: showPhone ?? this.showPhone,
      showEmail: showEmail ?? this.showEmail,
    );
  }

  factory ContactVisibilityEntity.fromJson(Map<String, dynamic> json) =>
      _$ContactVisibilityEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ContactVisibilityEntityToJson(this);

  @override
  List<Object?> get props => [
        showPhone,
        showEmail,
      ];
}
