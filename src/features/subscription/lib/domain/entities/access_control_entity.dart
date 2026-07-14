import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:subscription/subscription.dart';

// Auto generate Subscription entity from json and to json
part 'access_control_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class AccessControlEntity extends Equatable {
  // todo! create your required fields

  @JsonKey(defaultValue: true)
  final bool? readOnlyInGrace;

  @JsonKey(defaultValue: true)
  final bool? allowExport;

  const AccessControlEntity({
    this.readOnlyInGrace,
    this.allowExport,
  });

  AccessControlEntity copyWith({
    bool? readOnlyInGrace,
    bool? allowExport,
  }) {
    return AccessControlEntity(
      readOnlyInGrace: readOnlyInGrace ?? this.readOnlyInGrace,
      allowExport: allowExport ?? this.allowExport,
    );
  }

  factory AccessControlEntity.fromJson(Map<String, dynamic> json) =>
      _$AccessControlEntityFromJson(json);

  Map<String, dynamic> toJson() => _$AccessControlEntityToJson(this);

  @override
  List<Object?> get props => [
        readOnlyInGrace,
        allowExport,
      ];
}
