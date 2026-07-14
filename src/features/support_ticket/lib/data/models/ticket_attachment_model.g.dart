// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ticket_attachment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TicketAttachmentModel _$TicketAttachmentModelFromJson(
        Map<String, dynamic> json) =>
    TicketAttachmentModel(
      fileUrl: json['fileUrl'] as String?,
      fileType: json['fileType'] as String?,
      fileName: json['fileName'] as String?,
    );

Map<String, dynamic> _$TicketAttachmentModelToJson(
  TicketAttachmentModel instance,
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
