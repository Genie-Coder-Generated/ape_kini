import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:document/domain/repositories/i_repositories/i_document_image_repository.dart';

class DeleteDocumentImage extends IEitherUseCase<bool, String> {
  final IDocumentImageRepository _iDocumentImageRepository;

  DeleteDocumentImage(this._iDocumentImageRepository);

  @override
  Future<Either<IFailure, bool>> call(String params) async =>
      _iDocumentImageRepository.deleteDocumentImage(params);
}
