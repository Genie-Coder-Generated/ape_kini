import 'package:cross_file/cross_file.dart';

import 'package:fire_storage_impl/fire_storage_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:review/constants/review_fire_storage_path_const.dart';
import 'package:review/constants/review_txt_const.dart';
import 'package:review/data/data_sources/fire_storage_data_sources/i_data_sources/i_review_image_service.dart';

class ReviewImageServiceFireStorageDataSourceImpl
    implements IReviewImageService {
  ReviewImageServiceFireStorageDataSourceImpl(
      {required this.iFireStorageService});

  final IFireStorageService iFireStorageService;

  @override
  Future<String?> uploadReviewImage({
    String? fileName,
    required String shopId,
    required String productId,
    required XFile pickedFile,
    ProgressCallback? onProgress,
  }) async {
    try {
      final String collectionPath = ReviewFireStoragePathConst.reviewCollection(
        shopId: shopId,
        productId: productId,
      );

      return await iFireStorageService.uploadFile(
        file: pickedFile,
        fileName: fileName,
        collectionPath: collectionPath,
        uploadingToastTxt: ReviewTxtConst.reviewImageUploading,
        onProgress: onProgress,
      );
    } catch (e) {
      debugPrint(
          'ReviewImageServiceFireStorageDataSourceImpl | uploadReviewImage | Error: $e');
      return null;
    }
  }

  @override
  Future<bool> deleteReviewImage({required String imgUrl}) async {
    try {
      return await iFireStorageService.deleteFile(
          fileUrl: imgUrl,
          successTxt: ReviewTxtConst.reviewDeletedSuccessfully);
    } catch (e) {
      debugPrint(
          'ReviewImageServiceFireStorageDataSourceImpl | deleteReviewImage | Error: $e');
      return false;
    }
  }
}
