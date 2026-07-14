import 'package:staff/applications/data/models/staff_image_data.dart';
import 'package:staff/constants/staff_txt_const.dart';
import 'package:staff/domain/usecases/delete_staff_image.dart';
import 'package:staff/domain/usecases/upload_staff_image.dart';
import 'package:i_tdd/extensions/either_extentions.dart';
import 'package:i_tdd/i_tdd.dart';

class StaffImageManager {
  final DeleteStaffImage deleteStaffImage;
  final UploadStaffImage uploadStaffImage;

  StaffImageManager({
    required this.uploadStaffImage,
    required this.deleteStaffImage,
  });

  /// Upload image with progress callback
  Future<void> uploadImage({
    required StaffImageData staffImageData,
    void Function(String imageUrl)? onSuccess,
    void Function(String message)? onFailure,
  }) async {
    final result = await uploadStaffImage(staffImageData);

    result.handleReport(
      onSuccess: onSuccess,
      onFailed: onFailure,
      successMsg: StaffTxtConst.staffImageUploadedSuccessfully,
    );
  }

  /// Delete image
  Future<void> deleteImage({
    required String imgUrl,
    String? successMsg,
    void Function()? onSuccess,
    void Function(String)? onFailure,
  }) async {
    final result = await deleteStaffImage(imgUrl);

    result.handleReport(
      onSuccess: (_) => onSuccess?.call(),
      onFailed: onFailure,
      successMsg: successMsg,
    );
  }
}
