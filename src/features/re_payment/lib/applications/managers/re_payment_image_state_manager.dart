import 'package:cross_file/cross_file.dart';
import 'package:re_payment/applications/data/builders/i_builder/i_re_payment_data_builder.dart';
import 'package:re_payment/applications/data/models/re_payment_image_data.dart';
import 'package:re_payment/applications/managers/re_payment_image_manager.dart';
import 'package:reusable_editor/reusable_editor.dart';

class RePaymentImageStateManager {
  RePaymentImageStateManager({
    required this.rePaymentImageManager,
    required this.rePaymentDataBuilder,
  });

  final RePaymentImageManager rePaymentImageManager;
  final IRePaymentDataBuilder rePaymentDataBuilder;

  /// Uploads a single image using a method-level ImageFieldCubit
  Future<void> uploadImage({
    required String? rePaymentId,
    required String? shopId,
    required String? customerId,
    required XFile? pickedFile,
    ImageFieldCubit? cubit,
  }) async {
    if (pickedFile == null) return;

    final imageData = rePaymentDataBuilder.buildImageData(
      rePaymentId: rePaymentId,
      shopId: shopId,
      customerId: customerId,
      pickedFile: pickedFile,
      onProgress: cubit?.updateUploadProgress,
    );

    if (imageData == null) return;

    cubit?.startUpload();

    try {
      await rePaymentImageManager.uploadImage(
        rePaymentImageData: imageData,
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
      await rePaymentImageManager.deleteImage(
        imgUrl: imgUrl,
        onSuccess: () => cubit?.finishDelete(),
        onFailure: (errorMessage) => cubit?.failDelete(error: errorMessage),
      );
    } catch (e) {
      cubit?.failDelete(error: e.toString());
    }
  }
}
