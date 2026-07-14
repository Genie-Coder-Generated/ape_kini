import 'package:cross_file/cross_file.dart';
import 'package:review/applications/data/models/review_delete_image.dart';
import 'package:review/applications/data/models/review_image_data.dart';

import 'package:review/applications/data/models/review_delete_data.dart';
import 'package:review/applications/data/models/review_form_data.dart';
import 'package:review/domain/entities/review_entity.dart';

abstract class IReviewDataBuilder {
  /// Builds form data for saving or updating
  ReviewFormData? buildFormData({
    required ReviewEntity? reviewEntity,
    XFile? pickedFile,
    required String? shopId,
    required String? productId,
  });

  /// Builds delete request data
  ReviewDeleteData? buildDeleteData({
    required String? reviewId,
    String? imgUrl,
    required String? shopId,
    required String? productId,
  });

  /// Builds image upload request data
  ReviewImageData? buildImageData({
    required String? reviewId,
    required XFile? pickedFile,
    required String? shopId,
    required String? productId,
    void Function(double progress)? onProgress,
  });

  /// Builds image delete request data
  ReviewDeleteImage? buildDeleteImage({
    required String? reviewId,
    String? imgUrl,
    required String? shopId,
    required String? productId,
  });
}
