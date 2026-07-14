import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:document/applications/data/models/document_form_data.dart';
import 'package:document/applications/data/models/document_delete_data.dart';
import 'package:document/applications/data/models/document_list_query.dart';
import 'package:document/applications/data/models/document_query.dart';
import 'package:document/data/data_sources/fire_store_data_sources/i_data_sources/i_document_service_fire_store_data_source.dart';

import '../../data/models/document_model.dart';
import '../entities/document_entity.dart';
import 'i_repositories/i_document_repository.dart';

class DocumentRepositoryFireStoreDataSourceImpl implements IDocumentRepository {
  DocumentRepositoryFireStoreDataSourceImpl(
      {required this.iDocumentServiceFireStoreDataSource});

  final IDocumentServiceFireStoreDataSource iDocumentServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveDocument(
      DocumentFormData documentFormData) async {
    try {
      DocumentEntity documentEntity = documentFormData.documentEntity;
      final DocumentModel documentModel =
          DocumentModel.fromJson(documentEntity.toJson());

      final String riderId = documentFormData.riderId;

      final String? documentId =
          await iDocumentServiceFireStoreDataSource.saveDocument(
        document: documentModel,
        riderId: riderId,
      );

      if (documentId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(documentId);
    } catch (e) {
      debugPrint(
          'DocumentRepositoryFireStoreDataSourceImpl | saveDocument | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateDocument(
      DocumentFormData documentFormData) async {
    try {
      DocumentEntity documentEntity = documentFormData.documentEntity;
      final DocumentModel documentModel =
          DocumentModel.fromJson(documentEntity.toJson());

      final String riderId = documentFormData.riderId;

      bool isUpdated = await iDocumentServiceFireStoreDataSource.updateDocument(
        document: documentModel,
        riderId: riderId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'DocumentRepositoryFireStoreDataSourceImpl | updateDocument | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteDocument(
      DocumentDeleteData documentDeleteData) async {
    try {
      String documentId = documentDeleteData.documentId;

      String riderId = documentDeleteData.riderId;

      bool hasDeleted =
          await iDocumentServiceFireStoreDataSource.deleteDocument(
        documentId: documentId,
        riderId: riderId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'DocumentRepositoryFireStoreDataSourceImpl | deleteDocument | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, DocumentEntity>> getDocument(
      DocumentQuery documentQuery) async {
    try {
      final String? documentId = documentQuery.documentId;

      final String? riderId = documentQuery.riderId;

      if (documentId == null || riderId == null) {
        return const Left<FireStoreDbFailure, DocumentEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final DocumentEntity? document =
          await iDocumentServiceFireStoreDataSource.getDocument(
        documentId: documentId,
        riderId: riderId,
      );

      if (document == null) {
        return const Left<DbFailure, DocumentEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, DocumentEntity>(document);
    } catch (e) {
      debugPrint(
          'DocumentRepositoryFireStoreDataSourceImpl | getDocument | error: $e');
      return const Left<DbFailure, DocumentEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<DocumentEntity>>> getStreamAllDocuments(
      DocumentListQuery documentListQuery) {
    try {
      final String? riderId = documentListQuery.riderId;

      if (riderId == null) {
        return none();
      }

      return optionOf<Stream<List<DocumentEntity>>>(
          iDocumentServiceFireStoreDataSource.getStreamAllDocuments(
        riderId: riderId,
      ));
    } catch (e) {
      debugPrint(
          'DocumentRepositoryFireStoreDataSourceImpl | getStreamAllDocuments | error: $e');
      return none();
    }
  }
}
