import 'package:due/applications/data/models/due_image_data.dart';
import 'package:due/constants/due_txt_const.dart';
import 'package:due/domain/usecases/delete_due_image.dart';
import 'package:due/domain/usecases/upload_due_image.dart';
import 'package:i_tdd/extensions/either_extentions.dart';
import 'package:i_tdd/i_tdd.dart';

class DueImageManager {
  final DeleteDueImage deleteDueImage;
  final UploadDueImage uploadDueImage;

  DueImageManager({
    required this.uploadDueImage,
    required this.deleteDueImage,
  });

  /// Upload image with progress callback
  Future<void> uploadImage({
    required DueImageData dueImageData,
    void Function(String imageUrl)? onSuccess,
    void Function(String message)? onFailure,
  }) async {
    final result = await uploadDueImage(dueImageData);

    result.handleReport(
      onSuccess: onSuccess,
      onFailed: onFailure,
      successMsg: DueTxtConst.dueImageUploadedSuccessfully,
    );
  }

  /// Delete image
  Future<void> deleteImage({
    required String imgUrl,
    String? successMsg,
    void Function()? onSuccess,
    void Function(String)? onFailure,
  }) async {
    final result = await deleteDueImage(imgUrl);

    result.handleReport(
      onSuccess: (_) => onSuccess?.call(),
      onFailed: onFailure,
      successMsg: successMsg,
    );
  }
}
