import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:document/domain/entities/document_entity.dart';
import 'package:document/domain/repositories/i_repositories/i_document_repository.dart';
import 'package:document/applications/data/models/document_query.dart';

class GetDocument implements IEitherUseCase<DocumentEntity, DocumentQuery> {
  final IDocumentRepository _iDocumentRepository;

  GetDocument(this._iDocumentRepository);

  @override
  Future<Either<IFailure, DocumentEntity>> call(DocumentQuery params) async =>
      _iDocumentRepository.getDocument(params);
}
