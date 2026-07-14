import 'package:review/data/models/review_model.dart';
import 'package:review/domain/entities/review_entity.dart';

abstract class IReviewServiceFireStoreDataSource {
  Future<String?> saveReview({
    required ReviewModel review,
    required String shopId,
    required String productId,
  });

  Future<bool> updateReview({
    required ReviewModel review,
    required String shopId,
    required String productId,
  });

  Future<bool> deleteReview({
    required String reviewId,
    required String shopId,
    required String productId,
  });

  Future<ReviewEntity?> getReview({
    required String reviewId,
    required String shopId,
    required String productId,
  });

  Stream<List<ReviewEntity>>? getStreamAllReviews({
    required String shopId,
    required String productId,
  });
}
