import 'package:cross_file/cross_file.dart';
import 'package:staff/applications/data/builders/i_builder/i_staff_data_builder.dart';
import 'package:staff/applications/data/models/staff_image_data.dart';
import 'package:staff/applications/managers/staff_image_manager.dart';
import 'package:reusable_editor/reusable_editor.dart';

class StaffImageStateManager {
  StaffImageStateManager({
    required this.staffImageManager,
    required this.staffDataBuilder,
  });

  final StaffImageManager staffImageManager;
  final IStaffDataBuilder staffDataBuilder;

  /// Uploads a single image using a method-level ImageFieldCubit
  Future<void> uploadImage({
    required String? staffId,
    required String? shopId,
    required XFile? pickedFile,
    ImageFieldCubit? cubit,
  }) async {
    if (pickedFile == null) return;

    final imageData = staffDataBuilder.buildImageData(
      staffId: staffId,
      shopId: shopId,
      pickedFile: pickedFile,
      onProgress: cubit?.updateUploadProgress,
    );

    if (imageData == null) return;

    cubit?.startUpload();

    try {
      await staffImageManager.uploadImage(
        staffImageData: imageData,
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
      await staffImageManager.deleteImage(
        imgUrl: imgUrl,
        onSuccess: () => cubit?.finishDelete(),
        onFailure: (errorMessage) => cubit?.failDelete(error: errorMessage),
      );
    } catch (e) {
      cubit?.failDelete(error: e.toString());
    }
  }
}
