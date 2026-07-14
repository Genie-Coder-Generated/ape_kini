import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:document/domain/entities/document_entity.dart';
import 'package:document/domain/repositories/i_repositories/i_document_repository.dart';
import 'package:document/applications/data/models/document_list_query.dart';

class GetStreamAllDocuments
    implements IOptionStreamUseCase<List<DocumentEntity>, DocumentListQuery> {
  final IDocumentRepository _iDocumentRepository;

  GetStreamAllDocuments(this._iDocumentRepository);

  @override
  Option<Stream<List<DocumentEntity>>> call(DocumentListQuery params) =>
      _iDocumentRepository.getStreamAllDocuments(params);
}
