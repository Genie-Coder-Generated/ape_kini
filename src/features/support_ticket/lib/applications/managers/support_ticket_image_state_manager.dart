import 'package:cross_file/cross_file.dart';
import 'package:support_ticket/applications/data/builders/i_builder/i_support_ticket_data_builder.dart';
import 'package:support_ticket/applications/data/models/support_ticket_image_data.dart';
import 'package:support_ticket/applications/managers/support_ticket_image_manager.dart';
import 'package:reusable_editor/reusable_editor.dart';

class SupportTicketImageStateManager {
  SupportTicketImageStateManager({
    required this.supportTicketImageManager,
    required this.supportTicketDataBuilder,
  });

  final SupportTicketImageManager supportTicketImageManager;
  final ISupportTicketDataBuilder supportTicketDataBuilder;

  /// Uploads a single image using a method-level ImageFieldCubit
  Future<void> uploadImage({
    required String? supportTicketId,
    required XFile? pickedFile,
    ImageFieldCubit? cubit,
  }) async {
    if (pickedFile == null) return;

    final imageData = supportTicketDataBuilder.buildImageData(
      supportTicketId: supportTicketId,
      pickedFile: pickedFile,
      onProgress: cubit?.updateUploadProgress,
    );

    if (imageData == null) return;

    cubit?.startUpload();

    try {
      await supportTicketImageManager.uploadImage(
        supportTicketImageData: imageData,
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
      await supportTicketImageManager.deleteImage(
        imgUrl: imgUrl,
        onSuccess: () => cubit?.finishDelete(),
        onFailure: (errorMessage) => cubit?.failDelete(error: errorMessage),
      );
    } catch (e) {
      cubit?.failDelete(error: e.toString());
    }
  }

  /// Uploads multiple images concurrently using individual matching ImageFieldCubits
  Future<void> uploadListImage({
    required String? supportTicketId,
    required List<XFile>? pickedFiles,
    List<ImageFieldCubit>? cubits,
  }) async {
    if (pickedFiles == null || pickedFiles.isEmpty) return;

    await Future.wait(
      pickedFiles.asMap().entries.map((entry) async {
        final int index = entry.key;
        final XFile pickedFile = entry.value;

        final ImageFieldCubit? individualCubit =
            (cubits != null && index < cubits.length) ? cubits[index] : null;

        await uploadImage(
          supportTicketId: supportTicketId,
          pickedFile: pickedFile,
          cubit: individualCubit,
        );
      }),
    );
  }

  /// Deletes multiple asset target links concurrently inside an Image List layout context
  Future<void> deleteListImage({
    required List<String>? imgUrls,
    List<ImageFieldCubit>? cubits,
  }) async {
    if (imgUrls == null || imgUrls.isEmpty) return;

    await Future.wait(
      imgUrls.asMap().entries.map((entry) async {
        final int index = entry.key;
        final String imgUrl = entry.value;

        final ImageFieldCubit? individualCubit =
            (cubits != null && index < cubits.length) ? cubits[index] : null;

        await deleteImage(
          imgUrl: imgUrl,
          cubit: individualCubit,
        );
      }),
    );
  }
}
