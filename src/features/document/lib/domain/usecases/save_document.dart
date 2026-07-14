import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:document/applications/data/models/document_form_data.dart';
import 'package:document/domain/repositories/i_repositories/i_document_repository.dart';

class SaveDocument implements IEitherUseCase<String, DocumentFormData> {
  final IDocumentRepository _iDocumentRepository;

  SaveDocument(this._iDocumentRepository);

  @override
  Future<Either<IFailure, String>> call(DocumentFormData params) async =>
      _iDocumentRepository.saveDocument(params);
}
