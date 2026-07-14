import 'package:cross_file/cross_file.dart';
import 'package:admin/applications/data/builders/i_builder/i_admin_data_builder.dart';
import 'package:admin/applications/data/models/admin_image_data.dart';
import 'package:admin/applications/managers/admin_image_manager.dart';
import 'package:reusable_editor/reusable_editor.dart';

class AdminImageStateManager {
  AdminImageStateManager({
    required this.adminImageManager,
    required this.adminDataBuilder,
  });

  final AdminImageManager adminImageManager;
  final IAdminDataBuilder adminDataBuilder;

  /// Uploads a single image using a method-level ImageFieldCubit
  Future<void> uploadImage({
    required String? adminId,
    required XFile? pickedFile,
    ImageFieldCubit? cubit,
  }) async {
    if (pickedFile == null) return;

    final imageData = adminDataBuilder.buildImageData(
      adminId: adminId,
      pickedFile: pickedFile,
      onProgress: cubit?.updateUploadProgress,
    );

    if (imageData == null) return;

    cubit?.startUpload();

    try {
      await adminImageManager.uploadImage(
        adminImageData: imageData,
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
      await adminImageManager.deleteImage(
        imgUrl: imgUrl,
        onSuccess: () => cubit?.finishDelete(),
        onFailure: (errorMessage) => cubit?.failDelete(error: errorMessage),
      );
    } catch (e) {
      cubit?.failDelete(error: e.toString());
    }
  }
}
