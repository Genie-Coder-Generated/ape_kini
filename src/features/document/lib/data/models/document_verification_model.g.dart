// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document_verification_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DocumentVerificationModel _$DocumentVerificationModelFromJson(
        Map<String, dynamic> json) =>
    DocumentVerificationModel(
      verifiedAt: json['verifiedAt'] as DateTime?,
      verifiedBy: json['verifiedBy'] == null
          ? null
          : ProfileEntity.fromJson(
              json['verifiedBy'] as Map<String, dynamic>,
            ),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$DocumentVerificationModelToJson(
  DocumentVerificationModel instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('verifiedAt', instance.verifiedAt);

  writeNotNull('verifiedBy', instance.verifiedBy);

  writeNotNull('notes', instance.notes);

  return val;
}
