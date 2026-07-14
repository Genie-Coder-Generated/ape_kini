import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:document/constants/document_fire_store_path_const.dart';
import 'i_data_sources/i_document_service_fire_store_data_source.dart';

import '../../../domain/entities/document_entity.dart';
import '../../models/document_model.dart';

class DocumentServiceFireStoreDataSourceImpl
    implements IDocumentServiceFireStoreDataSource {
  DocumentServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveDocument({
    required DocumentModel document,
    required String riderId,
  }) async {
    try {
      final String collectionPath =
          DocumentFireStorePathConst.documentCollection(
        riderId: riderId,
      );

      final String? documentId = await iFireStoreDbCrudService.saveDocument(
        data: document.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Document Saved Successfully',
      );
      debugPrint(
          'DocumentServiceFireStoreDataSourceImpl | saveDocument | documentId: $documentId');

      if (documentId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: DocumentModel(id: documentId).toJson(),
          collectionPath: collectionPath,
          id: documentId,
        );
        return documentId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'DocumentServiceFireStoreDataSourceImpl | saveDocument | Error saving Document: $e');
      return null;
    }
  }

  @override
  Future<bool> updateDocument({
    required DocumentModel document,
    required String riderId,
  }) async {
    try {
      final String? documentId = document.id;

      if (documentId != null) {
        final String collectionPath =
            DocumentFireStorePathConst.documentCollection(
          riderId: riderId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: document.toJson(),
          collectionPath: collectionPath,
          id: documentId,
          successTxt: 'Document updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'DocumentServiceFireStoreDataSourceImpl | updateDocument | Error updating Document: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteDocument({
    required String documentId,
    required String riderId,
  }) async {
    try {
      final String collectionPath =
          DocumentFireStorePathConst.documentCollection(
        riderId: riderId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: documentId,
        successTxt: 'Document deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'DocumentServiceFireStoreDataSourceImpl | deleteDocument | Error deleting Document: $e');
      return false;
    }
  }

  @override
  Future<DocumentEntity?> getDocument({
    required String documentId,
    required String riderId,
  }) async {
    try {
      final String collectionPath = DocumentFireStorePathConst.documentById(
        documentId: documentId,
        riderId: riderId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: documentId);

      return json != null ? DocumentModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'DocumentServiceFireStoreDataSourceImpl | getDocument | error: $e');
      return null;
    }
  }

  @override
  Stream<List<DocumentEntity>>? getStreamAllDocuments({
    required String riderId,
  }) {
    try {
      final String collectionPath =
          DocumentFireStorePathConst.documentCollection(
        riderId: riderId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream((json) => DocumentModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'DocumentServiceFireStoreDataSourceImpl | getStreamAllDocuments | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'expiryDate',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
