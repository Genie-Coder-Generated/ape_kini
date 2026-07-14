import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:rider/applications/data/models/rider_image_data.dart';

import '../repositories/i_repositories/i_rider_image_repository.dart';

class UploadRiderImage extends IEitherUseCase<String, RiderImageData> {
  final IRiderImageRepository _iRiderImageRepository;

  UploadRiderImage(this._iRiderImageRepository);

  @override
  Future<Either<IFailure, String>> call(RiderImageData params) async =>
      _iRiderImageRepository.uploadRiderImage(params);
}
