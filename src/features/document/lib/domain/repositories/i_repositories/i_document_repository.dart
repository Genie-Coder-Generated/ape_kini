import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:document/applications/data/models/document_form_data.dart';
import 'package:document/applications/data/models/document_delete_data.dart';
import 'package:document/applications/data/models/document_list_query.dart';
import 'package:document/applications/data/models/document_query.dart';

import '../../entities/document_entity.dart';

abstract class IDocumentRepository {
  Future<Either<IFailure, String>> saveDocument(
      DocumentFormData documentFormData);
  Future<Either<IFailure, bool>> updateDocument(
      DocumentFormData documentFormData);
  Future<Either<IFailure, bool>> deleteDocument(
      DocumentDeleteData documentDeleteData);
  Future<Either<IFailure, DocumentEntity>> getDocument(
      DocumentQuery documentQuery);

  Option<Stream<List<DocumentEntity>>> getStreamAllDocuments(
      DocumentListQuery documentListQuery);
}
