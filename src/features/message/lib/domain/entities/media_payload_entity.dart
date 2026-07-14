import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:message/message.dart';

// Auto generate Message entity from json and to json
part 'media_payload_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class MediaPayloadEntity extends Equatable {
  // todo! create your required fields

  final String? url;

  @JsonKey(defaultValue: 0)
  final int? fileSize;

  final String? fileName;

  final String? mimeType;

  const MediaPayloadEntity({
    this.url,
    this.fileSize,
    this.fileName,
    this.mimeType,
  });

  MediaPayloadEntity copyWith({
    String? url,
    int? fileSize,
    String? fileName,
    String? mimeType,
  }) {
    return MediaPayloadEntity(
      url: url ?? this.url,
      fileSize: fileSize ?? this.fileSize,
      fileName: fileName ?? this.fileName,
      mimeType: mimeType ?? this.mimeType,
    );
  }

  MediaPayloadEntity copyWithImageInfo({
    required MediaPayloadEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      url: fileResponseEntity?.imgUrl,
    );
  }

  factory MediaPayloadEntity.fromJson(Map<String, dynamic> json) =>
      _$MediaPayloadEntityFromJson(json);

  Map<String, dynamic> toJson() => _$MediaPayloadEntityToJson(this);

  @override
  List<Object?> get props => [
        url,
        fileSize,
        fileName,
        mimeType,
      ];
}
