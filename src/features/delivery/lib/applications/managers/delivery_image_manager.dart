import 'package:delivery/applications/data/models/delivery_image_data.dart';
import 'package:delivery/constants/delivery_txt_const.dart';
import 'package:delivery/domain/usecases/delete_delivery_image.dart';
import 'package:delivery/domain/usecases/upload_delivery_image.dart';
import 'package:i_tdd/extensions/either_extentions.dart';
import 'package:i_tdd/i_tdd.dart';

class DeliveryImageManager {
  final DeleteDeliveryImage deleteDeliveryImage;
  final UploadDeliveryImage uploadDeliveryImage;

  DeliveryImageManager({
    required this.uploadDeliveryImage,
    required this.deleteDeliveryImage,
  });

  /// Upload image with progress callback
  Future<void> uploadImage({
    required DeliveryImageData deliveryImageData,
    void Function(String imageUrl)? onSuccess,
    void Function(String message)? onFailure,
  }) async {
    final result = await uploadDeliveryImage(deliveryImageData);

    result.handleReport(
      onSuccess: onSuccess,
      onFailed: onFailure,
      successMsg: DeliveryTxtConst.deliveryImageUploadedSuccessfully,
    );
  }

  /// Delete image
  Future<void> deleteImage({
    required String imgUrl,
    String? successMsg,
    void Function()? onSuccess,
    void Function(String)? onFailure,
  }) async {
    final result = await deleteDeliveryImage(imgUrl);

    result.handleReport(
      onSuccess: (_) => onSuccess?.call(),
      onFailed: onFailure,
      successMsg: successMsg,
    );
  }
}
