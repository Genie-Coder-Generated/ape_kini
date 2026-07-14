import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:document/applications/data/models/document_form_data.dart';
import 'package:document/domain/repositories/i_repositories/i_document_repository.dart';

class UpdateDocument implements IEitherUseCase<bool, DocumentFormData> {
  final IDocumentRepository _iDocumentRepository;

  UpdateDocument(this._iDocumentRepository);

  @override
  Future<Either<IFailure, bool>> call(DocumentFormData params) async =>
      _iDocumentRepository.updateDocument(params);
}
