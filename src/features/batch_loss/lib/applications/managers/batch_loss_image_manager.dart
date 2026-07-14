import 'package:batch_loss/applications/data/models/batch_loss_image_data.dart';
import 'package:batch_loss/constants/batch_loss_txt_const.dart';
import 'package:batch_loss/domain/usecases/delete_batch_loss_image.dart';
import 'package:batch_loss/domain/usecases/upload_batch_loss_image.dart';
import 'package:i_tdd/extensions/either_extentions.dart';
import 'package:i_tdd/i_tdd.dart';

class BatchLossImageManager {
  final DeleteBatchLossImage deleteBatchLossImage;
  final UploadBatchLossImage uploadBatchLossImage;

  BatchLossImageManager({
    required this.uploadBatchLossImage,
    required this.deleteBatchLossImage,
  });

  /// Upload image with progress callback
  Future<void> uploadImage({
    required BatchLossImageData batchLossImageData,
    void Function(String imageUrl)? onSuccess,
    void Function(String message)? onFailure,
  }) async {
    final result = await uploadBatchLossImage(batchLossImageData);

    result.handleReport(
      onSuccess: onSuccess,
      onFailed: onFailure,
      successMsg: BatchLossTxtConst.batchLossImageUploadedSuccessfully,
    );
  }

  /// Delete image
  Future<void> deleteImage({
    required String imgUrl,
    String? successMsg,
    void Function()? onSuccess,
    void Function(String)? onFailure,
  }) async {
    final result = await deleteBatchLossImage(imgUrl);

    result.handleReport(
      onSuccess: (_) => onSuccess?.call(),
      onFailed: onFailure,
      successMsg: successMsg,
    );
  }
}
