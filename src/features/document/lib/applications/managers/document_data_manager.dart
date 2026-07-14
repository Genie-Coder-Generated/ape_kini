import 'package:document/applications/data/models/document_delete_data.dart';
import 'package:document/applications/data/models/document_form_data.dart';
import 'package:document/constants/document_txt_const.dart';
import 'package:document/domain/usecases/delete_document.dart';
import 'package:document/domain/usecases/save_document.dart';
import 'package:document/domain/usecases/update_document.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class DocumentDataManager {
  final SaveDocument saveDocument;
  final UpdateDocument updateDocument;
  final DeleteDocument deleteDocument;

  DocumentDataManager({
    required this.saveDocument,
    required this.updateDocument,
    required this.deleteDocument,
  });

  Future<String?> saveDocumentInfo({
    required DocumentFormData documentFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveDocument(
      documentFormData,
    );

    return eitherResponse.handleReport(
      successMsg: DocumentTxtConst.documentSavedSuccessfully,
    );
  }

  Future<void> updateDocumentInfo({
    required DocumentFormData documentFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateDocument(
      documentFormData,
    );

    eitherResponse.handleReport(
      successMsg: DocumentTxtConst.documentUpdatedSuccessfully,
    );
  }

  Future<void> deleteDocumentInfo({
    required DocumentDeleteData documentDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteDocument(
      documentDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: DocumentTxtConst.documentDeletedSuccessfully,
    );
  }
}
