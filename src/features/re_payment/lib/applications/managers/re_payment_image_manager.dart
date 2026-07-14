import 'package:re_payment/applications/data/models/re_payment_image_data.dart';
import 'package:re_payment/constants/re_payment_txt_const.dart';
import 'package:re_payment/domain/usecases/delete_re_payment_image.dart';
import 'package:re_payment/domain/usecases/upload_re_payment_image.dart';
import 'package:i_tdd/extensions/either_extentions.dart';
import 'package:i_tdd/i_tdd.dart';

class RePaymentImageManager {
  final DeleteRePaymentImage deleteRePaymentImage;
  final UploadRePaymentImage uploadRePaymentImage;

  RePaymentImageManager({
    required this.uploadRePaymentImage,
    required this.deleteRePaymentImage,
  });

  /// Upload image with progress callback
  Future<void> uploadImage({
    required RePaymentImageData rePaymentImageData,
    void Function(String imageUrl)? onSuccess,
    void Function(String message)? onFailure,
  }) async {
    final result = await uploadRePaymentImage(rePaymentImageData);

    result.handleReport(
      onSuccess: onSuccess,
      onFailed: onFailure,
      successMsg: RePaymentTxtConst.rePaymentImageUploadedSuccessfully,
    );
  }

  /// Delete image
  Future<void> deleteImage({
    required String imgUrl,
    String? successMsg,
    void Function()? onSuccess,
    void Function(String)? onFailure,
  }) async {
    final result = await deleteRePaymentImage(imgUrl);

    result.handleReport(
      onSuccess: (_) => onSuccess?.call(),
      onFailed: onFailure,
      successMsg: successMsg,
    );
  }
}
