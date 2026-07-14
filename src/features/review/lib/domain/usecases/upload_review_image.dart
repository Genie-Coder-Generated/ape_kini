import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:review/applications/data/models/review_image_data.dart';

import '../repositories/i_repositories/i_review_image_repository.dart';

class UploadReviewImage extends IEitherUseCase<String, ReviewImageData> {
  final IReviewImageRepository _iReviewImageRepository;

  UploadReviewImage(this._iReviewImageRepository);

  @override
  Future<Either<IFailure, String>> call(ReviewImageData params) async =>
      _iReviewImageRepository.uploadReviewImage(params);
}
