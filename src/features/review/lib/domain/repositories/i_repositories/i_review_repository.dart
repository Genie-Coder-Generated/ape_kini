import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:review/applications/data/models/review_form_data.dart';
import 'package:review/applications/data/models/review_delete_data.dart';
import 'package:review/applications/data/models/review_list_query.dart';
import 'package:review/applications/data/models/review_query.dart';

import '../../entities/review_entity.dart';

abstract class IReviewRepository {
  Future<Either<IFailure, String>> saveReview(ReviewFormData reviewFormData);
  Future<Either<IFailure, bool>> updateReview(ReviewFormData reviewFormData);
  Future<Either<IFailure, bool>> deleteReview(
      ReviewDeleteData reviewDeleteData);
  Future<Either<IFailure, ReviewEntity>> getReview(ReviewQuery reviewQuery);

  Option<Stream<List<ReviewEntity>>> getStreamAllReviews(
      ReviewListQuery reviewListQuery);
}
