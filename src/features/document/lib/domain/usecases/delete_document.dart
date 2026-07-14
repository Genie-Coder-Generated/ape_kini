import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:document/applications/data/models/document_delete_data.dart';
import 'package:document/domain/repositories/i_repositories/i_document_repository.dart';

class DeleteDocument implements IEitherUseCase<bool, DocumentDeleteData> {
  final IDocumentRepository _iDocumentRepository;

  DeleteDocument(this._iDocumentRepository);

  @override
  Future<Either<IFailure, bool>> call(DocumentDeleteData params) async =>
      _iDocumentRepository.deleteDocument(params);
}
