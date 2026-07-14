import 'package:rider/applications/data/models/rider_image_data.dart';
import 'package:rider/constants/rider_txt_const.dart';
import 'package:rider/domain/usecases/delete_rider_image.dart';
import 'package:rider/domain/usecases/upload_rider_image.dart';
import 'package:i_tdd/extensions/either_extentions.dart';
import 'package:i_tdd/i_tdd.dart';

class RiderImageManager {
  final DeleteRiderImage deleteRiderImage;
  final UploadRiderImage uploadRiderImage;

  RiderImageManager({
    required this.uploadRiderImage,
    required this.deleteRiderImage,
  });

  /// Upload image with progress callback
  Future<void> uploadImage({
    required RiderImageData riderImageData,
    void Function(String imageUrl)? onSuccess,
    void Function(String message)? onFailure,
  }) async {
    final result = await uploadRiderImage(riderImageData);

    result.handleReport(
      onSuccess: onSuccess,
      onFailed: onFailure,
      successMsg: RiderTxtConst.riderImageUploadedSuccessfully,
    );
  }

  /// Delete image
  Future<void> deleteImage({
    required String imgUrl,
    String? successMsg,
    void Function()? onSuccess,
    void Function(String)? onFailure,
  }) async {
    final result = await deleteRiderImage(imgUrl);

    result.handleReport(
      onSuccess: (_) => onSuccess?.call(),
      onFailed: onFailure,
      successMsg: successMsg,
    );
  }
}
