import 'package:document/data/models/document_model.dart';
import 'package:document/domain/entities/document_entity.dart';

extension DocumentModelToEntity on DocumentModel {
  DocumentEntity toEntity() {
    return DocumentEntity(
        id: id,
        documentImage: documentImage,
        documentNumber: documentNumber,
        expiryDate: expiryDate,
        verifiedAt: verifiedAt,
        createdAt: createdAt,
        verifiedBy: verifiedBy,
        documentType: documentType,
        status: status,
        notes: notes);
  }
}

extension DocumentEntityToModel on DocumentEntity {
  DocumentModel toModel() {
    return DocumentModel(
        id: id,
        documentImage: documentImage,
        documentNumber: documentNumber,
        expiryDate: expiryDate,
        verifiedAt: verifiedAt,
        createdAt: createdAt,
        verifiedBy: verifiedBy,
        documentType: documentType,
        status: status,
        notes: notes);
  }
}
