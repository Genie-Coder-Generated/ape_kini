import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:document/applications/data/models/document_image_data.dart';

import '../repositories/i_repositories/i_document_image_repository.dart';

class UploadDocumentImage extends IEitherUseCase<String, DocumentImageData> {
  final IDocumentImageRepository _iDocumentImageRepository;

  UploadDocumentImage(this._iDocumentImageRepository);

  @override
  Future<Either<IFailure, String>> call(DocumentImageData params) async =>
      _iDocumentImageRepository.uploadDocumentImage(params);
}
