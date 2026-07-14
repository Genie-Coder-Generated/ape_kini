import 'package:cross_file/cross_file.dart';
import 'package:issue/applications/data/builders/i_builder/i_issue_data_builder.dart';
import 'package:issue/applications/data/models/issue_image_data.dart';
import 'package:issue/applications/managers/issue_image_manager.dart';
import 'package:reusable_editor/reusable_editor.dart';

class IssueImageStateManager {
  IssueImageStateManager({
    required this.issueImageManager,
    required this.issueDataBuilder,
  });

  final IssueImageManager issueImageManager;
  final IIssueDataBuilder issueDataBuilder;

  /// Uploads a single image using a method-level ImageFieldCubit
  Future<void> uploadImage({
    required String? issueId,
    required XFile? pickedFile,
    ImageFieldCubit? cubit,
  }) async {
    if (pickedFile == null) return;

    final imageData = issueDataBuilder.buildImageData(
      issueId: issueId,
      pickedFile: pickedFile,
      onProgress: cubit?.updateUploadProgress,
    );

    if (imageData == null) return;

    cubit?.startUpload();

    try {
      await issueImageManager.uploadImage(
        issueImageData: imageData,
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
      await issueImageManager.deleteImage(
        imgUrl: imgUrl,
        onSuccess: () => cubit?.finishDelete(),
        onFailure: (errorMessage) => cubit?.failDelete(error: errorMessage),
      );
    } catch (e) {
      cubit?.failDelete(error: e.toString());
    }
  }
}
