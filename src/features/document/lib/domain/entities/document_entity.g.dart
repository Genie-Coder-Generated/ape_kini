// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DocumentEntity _$DocumentEntityFromJson(
  Map<String, dynamic> json,
) =>
    DocumentEntity(
      id: json['id'] as String?,
      documentImage: json['documentImage'] as String?,
      documentNumber: json['documentNumber'] as String?,
      expiryDate: json['expiryDate'] as DateTime?,
      verifiedAt: json['verifiedAt'] as DateTime?,
      createdAt: json['createdAt'] as DateTime?,
      verifiedBy: json['verifiedBy'] == null
          ? null
          : ProfileEntity.fromJson(
              json['verifiedBy'] as Map<String, dynamic>,
            ),
      documentType: json['documentType'] as DocumentType?,
      status: json['status'] as DocumentStatus?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$DocumentEntityToJson(
  DocumentEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);

  writeNotNull('documentImage', instance.documentImage);

  writeNotNull('documentNumber', instance.documentNumber);

  writeNotNull('expiryDate', instance.expiryDate);

  writeNotNull('verifiedAt', instance.verifiedAt);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('verifiedBy', instance.verifiedBy);

  writeNotNull('documentType', instance.documentType);

  writeNotNull('status', instance.status);

  writeNotNull('notes', instance.notes);

  return val;
}
