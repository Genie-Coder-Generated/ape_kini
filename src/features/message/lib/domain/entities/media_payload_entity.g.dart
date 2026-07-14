// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_payload_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MediaPayloadEntity _$MediaPayloadEntityFromJson(
  Map<String, dynamic> json,
) =>
    MediaPayloadEntity(
      url: json['url'] as String?,
      fileSize: json['fileSize'] as int?,
      fileName: json['fileName'] as String?,
      mimeType: json['mimeType'] as String?,
    );

Map<String, dynamic> _$MediaPayloadEntityToJson(
  MediaPayloadEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('url', instance.url);

  writeNotNull('fileSize', instance.fileSize);

  writeNotNull('fileName', instance.fileName);

  writeNotNull('mimeType', instance.mimeType);

  return val;
}
