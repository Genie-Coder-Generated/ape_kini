import 'package:document/data/enums/document_type.dart';

import 'package:document/data/enums/document_status.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:document/document.dart';

import 'package:common/domain/entities/profile_entity.dart';

// Auto generate Document entity from json and to json
part 'document_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class DocumentEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  final String? documentImage;

  final String? documentNumber;

  final DateTime? expiryDate;

  final DateTime? verifiedAt;

  final DateTime? createdAt;

  final ProfileEntity? verifiedBy;

  final DocumentType? documentType;

  final DocumentStatus? status;

  final String? notes;

  const DocumentEntity({
    this.id,
    this.documentImage,
    this.documentNumber,
    this.expiryDate,
    this.verifiedAt,
    this.createdAt,
    this.verifiedBy,
    this.documentType,
    this.status,
    this.notes,
  });

  DocumentEntity copyWith({
    String? id,
    String? documentImage,
    String? documentNumber,
    DateTime? expiryDate,
    DateTime? verifiedAt,
    DateTime? createdAt,
    ProfileEntity? verifiedBy,
    DocumentType? documentType,
    DocumentStatus? status,
    String? notes,
  }) {
    return DocumentEntity(
      id: id ?? this.id,
      documentImage: documentImage ?? this.documentImage,
      documentNumber: documentNumber ?? this.documentNumber,
      expiryDate: expiryDate ?? this.expiryDate,
      verifiedAt: verifiedAt ?? this.verifiedAt,
      createdAt: createdAt ?? this.createdAt,
      verifiedBy: verifiedBy ?? this.verifiedBy,
      documentType: documentType ?? this.documentType,
      status: status ?? this.status,
      notes: notes ?? this.notes,
    );
  }

  DocumentEntity copyWithImageInfo({
    required DocumentEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      id: fileResponseEntity?.fileName,
      documentImage: fileResponseEntity?.imgUrl,
    );
  }

  factory DocumentEntity.fromJson(Map<String, dynamic> json) =>
      _$DocumentEntityFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        documentImage,
        documentNumber,
        expiryDate,
        verifiedAt,
        createdAt,
        verifiedBy,
        documentType,
        status,
        notes,
      ];
}
