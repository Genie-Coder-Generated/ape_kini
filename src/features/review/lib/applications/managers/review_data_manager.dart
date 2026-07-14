import 'package:review/applications/data/models/review_delete_data.dart';
import 'package:review/applications/data/models/review_form_data.dart';
import 'package:review/constants/review_txt_const.dart';
import 'package:review/domain/usecases/delete_review.dart';
import 'package:review/domain/usecases/save_review.dart';
import 'package:review/domain/usecases/update_review.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class ReviewDataManager {
  final SaveReview saveReview;
  final UpdateReview updateReview;
  final DeleteReview deleteReview;

  ReviewDataManager({
    required this.saveReview,
    required this.updateReview,
    required this.deleteReview,
  });

  Future<String?> saveReviewInfo({
    required ReviewFormData reviewFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveReview(
      reviewFormData,
    );

    return eitherResponse.handleReport(
      successMsg: ReviewTxtConst.reviewSavedSuccessfully,
    );
  }

  Future<void> updateReviewInfo({
    required ReviewFormData reviewFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateReview(
      reviewFormData,
    );

    eitherResponse.handleReport(
      successMsg: ReviewTxtConst.reviewUpdatedSuccessfully,
    );
  }

  Future<void> deleteReviewInfo({
    required ReviewDeleteData reviewDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteReview(
      reviewDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: ReviewTxtConst.reviewDeletedSuccessfully,
    );
  }
}
