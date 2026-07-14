import 'package:cross_file/cross_file.dart';
import 'package:review/applications/data/builders/i_builder/i_review_data_builder.dart';
import 'package:review/applications/data/models/review_image_data.dart';
import 'package:review/applications/managers/review_image_manager.dart';
import 'package:reusable_editor/reusable_editor.dart';

class ReviewImageStateManager {
  ReviewImageStateManager({
    required this.reviewImageManager,
    required this.reviewDataBuilder,
  });

  final ReviewImageManager reviewImageManager;
  final IReviewDataBuilder reviewDataBuilder;

  /// Uploads a single image using a method-level ImageFieldCubit
  Future<void> uploadImage({
    required String? reviewId,
    required String? shopId,
    required String? productId,
    required XFile? pickedFile,
    ImageFieldCubit? cubit,
  }) async {
    if (pickedFile == null) return;

    final imageData = reviewDataBuilder.buildImageData(
      reviewId: reviewId,
      shopId: shopId,
      productId: productId,
      pickedFile: pickedFile,
      onProgress: cubit?.updateUploadProgress,
    );

    if (imageData == null) return;

    cubit?.startUpload();

    try {
      await reviewImageManager.uploadImage(
        reviewImageData: imageData,
        onSuccess: (imgUrl) => cubit?.finishUpload(imageUrl: imgUrl),
        onFailure: (errorMessage) => cubit?.failUpload(error: errorMessage),
      );
    } catch (e) {
      cubit?.failUpload(error: e.toString());
    }
  }

  /// Deletes a single image field reference safely
  Future<void> deleteImage({
    required String? imgUrl,
    ImageFieldCubit? cubit,
  }) async {
    if (imgUrl == null) return;

    cubit?.startDelete();

    try {
      await reviewImageManager.deleteImage(
        imgUrl: imgUrl,
        onSuccess: () => cubit?.finishDelete(),
        onFailure: (errorMessage) => cubit?.failDelete(error: errorMessage),
      );
    } catch (e) {
      cubit?.failDelete(error: e.toString());
    }
  }

  /// Uploads multiple images concurrently using individual matching ImageFieldCubits
  Future<void> uploadListImage({
    required String? reviewId,
    required String? shopId,
    required String? productId,
    required List<XFile>? pickedFiles,
    List<ImageFieldCubit>? cubits,
  }) async {
    if (pickedFiles == null || pickedFiles.isEmpty) return;

    await Future.wait(
      pickedFiles.asMap().entries.map((entry) async {
        final int index = entry.key;
        final XFile pickedFile = entry.value;

        final ImageFieldCubit? individualCubit =
            (cubits != null && index < cubits.length) ? cubits[index] : null;

        await uploadImage(
          reviewId: reviewId,
          shopId: shopId,
          productId: productId,
          pickedFile: pickedFile,
          cubit: individualCubit,
        );
      }),
    );
  }

  /// Deletes multiple asset target links concurrently inside an Image List layout context
  Future<void> deleteListImage({
    required List<String>? imgUrls,
    List<ImageFieldCubit>? cubits,
  }) async {
    if (imgUrls == null || imgUrls.isEmpty) return;

    await Future.wait(
      imgUrls.asMap().entries.map((entry) async {
        final int index = entry.key;
        final String imgUrl = entry.value;

        final ImageFieldCubit? individualCubit =
            (cubits != null && index < cubits.length) ? cubits[index] : null;

        await deleteImage(
          imgUrl: imgUrl,
          cubit: individualCubit,
        );
      }),
    );
  }
}
