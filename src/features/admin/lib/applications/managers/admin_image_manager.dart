import 'package:admin/applications/data/models/admin_image_data.dart';
import 'package:admin/constants/admin_txt_const.dart';
import 'package:admin/domain/usecases/delete_admin_image.dart';
import 'package:admin/domain/usecases/upload_admin_image.dart';
import 'package:i_tdd/extensions/either_extentions.dart';
import 'package:i_tdd/i_tdd.dart';

class AdminImageManager {
  final DeleteAdminImage deleteAdminImage;
  final UploadAdminImage uploadAdminImage;

  AdminImageManager({
    required this.uploadAdminImage,
    required this.deleteAdminImage,
  });

  /// Upload image with progress callback
  Future<void> uploadImage({
    required AdminImageData adminImageData,
    void Function(String imageUrl)? onSuccess,
    void Function(String message)? onFailure,
  }) async {
    final result = await uploadAdminImage(adminImageData);

    result.handleReport(
      onSuccess: onSuccess,
      onFailed: onFailure,
      successMsg: AdminTxtConst.adminImageUploadedSuccessfully,
    );
  }

  /// Delete image
  Future<void> deleteImage({
    required String imgUrl,
    String? successMsg,
    void Function()? onSuccess,
    void Function(String)? onFailure,
  }) async {
    final result = await deleteAdminImage(imgUrl);

    result.handleReport(
      onSuccess: (_) => onSuccess?.call(),
      onFailed: onFailure,
      successMsg: successMsg,
    );
  }
}
