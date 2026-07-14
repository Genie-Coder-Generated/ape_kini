import 'package:review/applications/data/models/review_image_data.dart';
import 'package:review/constants/review_txt_const.dart';
import 'package:review/domain/usecases/delete_review_image.dart';
import 'package:review/domain/usecases/upload_review_image.dart';
import 'package:i_tdd/extensions/either_extentions.dart';
import 'package:i_tdd/i_tdd.dart';

class ReviewImageManager {
  final DeleteReviewImage deleteReviewImage;
  final UploadReviewImage uploadReviewImage;

  ReviewImageManager({
    required this.uploadReviewImage,
    required this.deleteReviewImage,
  });

  /// Upload image with progress callback
  Future<void> uploadImage({
    required ReviewImageData reviewImageData,
    void Function(String imageUrl)? onSuccess,
    void Function(String message)? onFailure,
  }) async {
    final result = await uploadReviewImage(reviewImageData);

    result.handleReport(
      onSuccess: onSuccess,
      onFailed: onFailure,
      successMsg: ReviewTxtConst.reviewImageUploadedSuccessfully,
    );
  }

  /// Delete image
  Future<void> deleteImage({
    required String imgUrl,
    String? successMsg,
    void Function()? onSuccess,
    void Function(String)? onFailure,
  }) async {
    final result = await deleteReviewImage(imgUrl);

    result.handleReport(
      onSuccess: (_) => onSuccess?.call(),
      onFailed: onFailure,
      successMsg: successMsg,
    );
  }
}
