import 'package:json_annotation/json_annotation.dart';
import 'package:message/domain/entities/media_payload_entity.dart';
// import 'package:message/message.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Message entity from json and to json
part 'media_payload_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class MediaPayloadModel extends MediaPayloadEntity {
  const MediaPayloadModel({
    super.url,
    super.fileSize,
    super.fileName,
    super.mimeType,
  });

  factory MediaPayloadModel.fromJson(Map<String, dynamic> json) =>
      _$MediaPayloadModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$MediaPayloadModelToJson(this);
}
