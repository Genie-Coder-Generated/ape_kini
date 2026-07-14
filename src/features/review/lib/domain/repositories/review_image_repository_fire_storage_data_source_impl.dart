import 'package:cross_file/cross_file.dart';

import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:review/applications/data/models/review_image_data.dart';
import 'package:review/data/data_sources/fire_storage_data_sources/i_data_sources/i_review_image_service.dart';
import 'package:review/data/data_sources/fire_store_data_sources/i_data_sources/i_review_service_fire_store_data_source.dart';
import 'package:review/data/models/review_model.dart';
import 'package:review/domain/repositories/i_repositories/i_review_image_repository.dart';

class ReviewImageRepositoryFireStorageDataSourceImpl
    extends IReviewImageRepository {
  ReviewImageRepositoryFireStorageDataSourceImpl({
    required this.iReviewImageService,
    required this.iReviewServiceFireStoreDataSource,
  });

  final IReviewImageService iReviewImageService;
  final IReviewServiceFireStoreDataSource iReviewServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> uploadReviewImage(
      ReviewImageData reviewImageData) async {
    try {
      final String shopId = reviewImageData.shopId;

      final String productId = reviewImageData.productId;

      final XFile pickedFile = reviewImageData.pickedFile;

      final String? reviewId = reviewImageData.reviewId;
      final void Function(double progress)? onProgress =
          reviewImageData.onProgress;

      debugPrint(
          'ReviewImageRepositoryFireStorageDataSourceImpl | uploadReviewImage | reviewId:$reviewId');

      if (pickedFile == null) {
        return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataNotFound),
        );
      }

      String? imgUrl = await iReviewImageService.uploadReviewImage(
        pickedFile: pickedFile,
        fileName: reviewId,
        shopId: shopId,
        productId: productId,
        onProgress: onProgress,
      );
      if (imgUrl == null) {
        return const Left<FireStorageFailure, String>(
            FireStorageFailure(FireStorageFailureType.referenceNotFound));
      }

      ReviewModel reviewModel = ReviewModel(
        id: reviewId,
      );

      bool isUpdated = await iReviewServiceFireStoreDataSource.updateReview(
        review: reviewModel,
        shopId: shopId,
        productId: productId,
      );

      return Right<IFailure, String>(imgUrl);
    } catch (e) {
      debugPrint(
          'ReviewImageRepositoryFireStorageDataSourceImpl | uploadFile | error: $e');
      return const Left<FireStorageFailure, String>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteReviewImage(String imgUrl) async {
    try {
      bool isDeleted =
          await iReviewImageService.deleteReviewImage(imgUrl: imgUrl);

      return Right<IFailure, bool>(isDeleted);
    } catch (e) {
      debugPrint(
          'ReviewImageRepositoryFireStorageDataSourceImpl | deleteFile | error: $e');
      return const Left<FireStorageFailure, bool>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }
}
