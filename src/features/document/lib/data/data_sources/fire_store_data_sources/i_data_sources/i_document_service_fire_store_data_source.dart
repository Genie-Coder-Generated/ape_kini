import 'package:document/data/models/document_model.dart';
import 'package:document/domain/entities/document_entity.dart';

abstract class IDocumentServiceFireStoreDataSource {
  Future<String?> saveDocument({
    required DocumentModel document,
    required String riderId,
  });

  Future<bool> updateDocument({
    required DocumentModel document,
    required String riderId,
  });

  Future<bool> deleteDocument({
    required String documentId,
    required String riderId,
  });

  Future<DocumentEntity?> getDocument({
    required String documentId,
    required String riderId,
  });

  Stream<List<DocumentEntity>>? getStreamAllDocuments({
    required String riderId,
  });
}
