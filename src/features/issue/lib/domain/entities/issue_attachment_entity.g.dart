// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'issue_attachment_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IssueAttachmentEntity _$IssueAttachmentEntityFromJson(
  Map<String, dynamic> json,
) =>
    IssueAttachmentEntity(
      fileUrl: json['fileUrl'] as String?,
      fileType: json['fileType'] as String?,
      uploadedAt: json['uploadedAt'] as DateTime?,
    );

Map<String, dynamic> _$IssueAttachmentEntityToJson(
  IssueAttachmentEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('fileUrl', instance.fileUrl);

  writeNotNull('fileType', instance.fileType);

  writeNotNull('uploadedAt', instance.uploadedAt);

  return val;
}
