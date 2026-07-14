import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:due/applications/data/models/due_image_data.dart';

import '../repositories/i_repositories/i_due_image_repository.dart';

class UploadDueImage extends IEitherUseCase<String, DueImageData> {
  final IDueImageRepository _iDueImageRepository;

  UploadDueImage(this._iDueImageRepository);

  @override
  Future<Either<IFailure, String>> call(DueImageData params) async =>
      _iDueImageRepository.uploadDueImage(params);
}
