import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:review/applications/data/models/review_image_data.dart';

abstract class IReviewImageRepository {
  Future<Either<IFailure, String>> uploadReviewImage(
      ReviewImageData reviewImageData);
  Future<Either<IFailure, bool>> deleteReviewImage(String imgUrl);
}
