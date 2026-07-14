// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'issue_attachment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IssueAttachmentModel _$IssueAttachmentModelFromJson(
        Map<String, dynamic> json) =>
    IssueAttachmentModel(
      fileUrl: json['fileUrl'] as String?,
      fileType: json['fileType'] as String?,
      uploadedAt: json['uploadedAt'] as DateTime?,
    );

Map<String, dynamic> _$IssueAttachmentModelToJson(
  IssueAttachmentModel instance,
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
