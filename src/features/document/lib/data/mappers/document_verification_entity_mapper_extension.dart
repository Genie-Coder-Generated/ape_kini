import 'package:document/data/models/document_verification_model.dart';
import 'package:document/domain/entities/document_verification_entity.dart';

extension DocumentVerificationModelToEntity on DocumentVerificationModel {
  DocumentVerificationEntity toEntity() {
    return DocumentVerificationEntity(
        verifiedAt: verifiedAt, verifiedBy: verifiedBy, notes: notes);
  }
}

extension DocumentVerificationEntityToModel on DocumentVerificationEntity {
  DocumentVerificationModel toModel() {
    return DocumentVerificationModel(
        verifiedAt: verifiedAt, verifiedBy: verifiedBy, notes: notes);
  }
}
