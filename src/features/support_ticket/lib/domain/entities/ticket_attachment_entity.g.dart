// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ticket_attachment_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TicketAttachmentEntity _$TicketAttachmentEntityFromJson(
  Map<String, dynamic> json,
) =>
    TicketAttachmentEntity(
      fileUrl: json['fileUrl'] as String?,
      fileType: json['fileType'] as String?,
      fileName: json['fileName'] as String?,
    );

Map<String, dynamic> _$TicketAttachmentEntityToJson(
  TicketAttachmentEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('fileUrl', instance.fileUrl);

  writeNotNull('fileType', instance.fileType);

  writeNotNull('fileName', instance.fileName);

  return val;
}
