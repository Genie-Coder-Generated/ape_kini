import 'package:cross_file/cross_file.dart';
import 'package:review/applications/data/models/review_delete_image.dart';
import 'package:review/applications/data/models/review_image_data.dart';

import 'package:review/applications/data/models/review_delete_data.dart';
import 'package:review/applications/data/models/review_form_data.dart';
import 'package:review/domain/entities/review_entity.dart';

import 'i_builder/i_review_data_builder.dart';

class ReviewDataBuilder implements IReviewDataBuilder {
  const ReviewDataBuilder();

  @override
  ReviewFormData? buildFormData({
    required ReviewEntity? reviewEntity,
    XFile? pickedFile,
    required String? shopId,
    required String? productId,
  }) {
    if (reviewEntity == null ||
        shopId == null ||
        shopId.isEmpty ||
        productId == null ||
        productId.isEmpty) {
      return null;
    }

    return ReviewFormData(
      reviewEntity: reviewEntity,
      pickedFile: pickedFile,
      shopId: shopId,
      productId: productId,
    );
  }

  @override
  ReviewDeleteData? buildDeleteData({
    required String? reviewId,
    String? imgUrl,
    required String? shopId,
    required String? productId,
  }) {
    if (reviewId == null ||
        shopId == null ||
        shopId.isEmpty ||
        productId == null ||
        productId.isEmpty) {
      return null;
    }

    return ReviewDeleteData(
      reviewId: reviewId,
      imgUrl: imgUrl,
      shopId: shopId,
      productId: productId,
    );
  }

  @override
  ReviewImageData? buildImageData({
    required String? reviewId,
    required XFile? pickedFile,
    required String? shopId,
    required String? productId,
    void Function(double progress)? onProgress,
  }) {
    if (reviewId == null ||
        shopId == null ||
        shopId.isEmpty ||
        productId == null ||
        productId.isEmpty ||
        pickedFile == null) {
      return null;
    }

    return ReviewImageData(
      reviewId: reviewId,
      pickedFile: pickedFile,
      onProgress: onProgress,
      shopId: shopId,
      productId: productId,
    );
  }

  @override
  ReviewDeleteImage? buildDeleteImage({
    required String? reviewId,
    String? imgUrl,
    required String? shopId,
    required String? productId,
  }) {
    if (reviewId == null ||
        shopId == null ||
        shopId.isEmpty ||
        productId == null ||
        productId.isEmpty) {
      return null;
    }

    return ReviewDeleteImage(
      reviewId: reviewId,
      imgUrl: imgUrl,
      shopId: shopId,
      productId: productId,
    );
  }
}
