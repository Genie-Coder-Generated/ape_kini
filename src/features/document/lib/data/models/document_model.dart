import 'package:document/data/enums/document_type.dart';

import 'package:document/data/enums/document_status.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:document/domain/entities/document_entity.dart';
// import 'package:document/document.dart';

import 'package:common/domain/entities/profile_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Document entity from json and to json
part 'document_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class DocumentModel extends DocumentEntity {
  const DocumentModel({
    super.id,
    super.documentImage,
    super.documentNumber,
    super.expiryDate,
    super.verifiedAt,
    super.createdAt,
    super.verifiedBy,
    super.documentType,
    super.status,
    super.notes,
  });

  factory DocumentModel.fromJson(Map<String, dynamic> json) =>
      _$DocumentModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$DocumentModelToJson(this);
}
