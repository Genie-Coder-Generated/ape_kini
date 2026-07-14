import 'package:cross_file/cross_file.dart';
import 'package:document/applications/data/builders/i_builder/i_document_data_builder.dart';
import 'package:document/applications/data/models/document_image_data.dart';
import 'package:document/applications/managers/document_image_manager.dart';
import 'package:reusable_editor/reusable_editor.dart';

class DocumentImageStateManager {
  DocumentImageStateManager({
    required this.documentImageManager,
    required this.documentDataBuilder,
  });

  final DocumentImageManager documentImageManager;
  final IDocumentDataBuilder documentDataBuilder;

  /// Uploads a single image using a method-level ImageFieldCubit
  Future<void> uploadImage({
    required String? documentId,
    required String? riderId,
    required XFile? pickedFile,
    ImageFieldCubit? cubit,
  }) async {
    if (pickedFile == null) return;

    final imageData = documentDataBuilder.buildImageData(
      documentId: documentId,
      riderId: riderId,
      pickedFile: pickedFile,
      onProgress: cubit?.updateUploadProgress,
    );

    if (imageData == null) return;

    cubit?.startUpload();

    try {
      await documentImageManager.uploadImage(
        documentImageData: imageData,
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
      await documentImageManager.deleteImage(
        imgUrl: imgUrl,
        onSuccess: () => cubit?.finishDelete(),
        onFailure: (errorMessage) => cubit?.failDelete(error: errorMessage),
      );
    } catch (e) {
      cubit?.failDelete(error: e.toString());
    }
  }
}
