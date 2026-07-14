import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:review/applications/data/models/review_form_data.dart';
import 'package:review/applications/data/models/review_delete_data.dart';
import 'package:review/applications/data/models/review_list_query.dart';
import 'package:review/applications/data/models/review_query.dart';
import 'package:review/data/data_sources/fire_store_data_sources/i_data_sources/i_review_service_fire_store_data_source.dart';

import '../../data/models/review_model.dart';
import '../entities/review_entity.dart';
import 'i_repositories/i_review_repository.dart';

class ReviewRepositoryFireStoreDataSourceImpl implements IReviewRepository {
  ReviewRepositoryFireStoreDataSourceImpl(
      {required this.iReviewServiceFireStoreDataSource});

  final IReviewServiceFireStoreDataSource iReviewServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveReview(
      ReviewFormData reviewFormData) async {
    try {
      ReviewEntity reviewEntity = reviewFormData.reviewEntity;
      final ReviewModel reviewModel =
          ReviewModel.fromJson(reviewEntity.toJson());

      final String shopId = reviewFormData.shopId;

      final String productId = reviewFormData.productId;

      final String? reviewId =
          await iReviewServiceFireStoreDataSource.saveReview(
        review: reviewModel,
        shopId: shopId,
        productId: productId,
      );

      if (reviewId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(reviewId);
    } catch (e) {
      debugPrint(
          'ReviewRepositoryFireStoreDataSourceImpl | saveReview | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateReview(
      ReviewFormData reviewFormData) async {
    try {
      ReviewEntity reviewEntity = reviewFormData.reviewEntity;
      final ReviewModel reviewModel =
          ReviewModel.fromJson(reviewEntity.toJson());

      final String shopId = reviewFormData.shopId;

      final String productId = reviewFormData.productId;

      bool isUpdated = await iReviewServiceFireStoreDataSource.updateReview(
        review: reviewModel,
        shopId: shopId,
        productId: productId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'ReviewRepositoryFireStoreDataSourceImpl | updateReview | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteReview(
      ReviewDeleteData reviewDeleteData) async {
    try {
      String reviewId = reviewDeleteData.reviewId;

      String shopId = reviewDeleteData.shopId;

      String productId = reviewDeleteData.productId;

      bool hasDeleted = await iReviewServiceFireStoreDataSource.deleteReview(
        reviewId: reviewId,
        shopId: shopId,
        productId: productId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'ReviewRepositoryFireStoreDataSourceImpl | deleteReview | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, ReviewEntity>> getReview(
      ReviewQuery reviewQuery) async {
    try {
      final String? reviewId = reviewQuery.reviewId;

      final String? shopId = reviewQuery.shopId;

      final String? productId = reviewQuery.productId;

      if (reviewId == null || shopId == null || productId == null) {
        return const Left<FireStoreDbFailure, ReviewEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final ReviewEntity? review =
          await iReviewServiceFireStoreDataSource.getReview(
        reviewId: reviewId,
        shopId: shopId,
        productId: productId,
      );

      if (review == null) {
        return const Left<DbFailure, ReviewEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, ReviewEntity>(review);
    } catch (e) {
      debugPrint(
          'ReviewRepositoryFireStoreDataSourceImpl | getReview | error: $e');
      return const Left<DbFailure, ReviewEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<ReviewEntity>>> getStreamAllReviews(
      ReviewListQuery reviewListQuery) {
    try {
      final String? shopId = reviewListQuery.shopId;

      final String? productId = reviewListQuery.productId;

      if (shopId == null || productId == null) {
        return none();
      }

      return optionOf<Stream<List<ReviewEntity>>>(
          iReviewServiceFireStoreDataSource.getStreamAllReviews(
        shopId: shopId,
        productId: productId,
      ));
    } catch (e) {
      debugPrint(
          'ReviewRepositoryFireStoreDataSourceImpl | getStreamAllReviews | error: $e');
      return none();
    }
  }
}
