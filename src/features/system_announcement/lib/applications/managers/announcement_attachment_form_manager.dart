import 'package:system_announcement/domain/entities/announcement_attachment_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:cross_file/cross_file.dart';

class AnnouncementAttachmentFormManager {
  AnnouncementAttachmentFormManager({
    required this.fileUrlFieldCubit,
    required this.fileTypeFieldCubit,
    required this.fileNameFieldCubit,
  });

  // ------- Declare Fields -------

  final ImageFieldCubit fileUrlFieldCubit;

  final TextFieldCubit fileTypeFieldCubit;

  final TextFieldCubit fileNameFieldCubit;

  // ------- Getters -------

  ImageFieldCubit get fileUrlCubit => fileUrlFieldCubit;

  TextFieldCubit get fileTypeCubit => fileTypeFieldCubit;

  TextFieldCubit get fileNameCubit => fileNameFieldCubit;

  // ------- Value getters -------

  String? get fileUrl => fileUrlFieldCubit.state.imageUrl;
  XFile? get fileUrlPickedFile => fileUrlFieldCubit.state.pickedFile;

  String? get fileType => fileTypeFieldCubit.state.value;

  String? get fileName => fileNameFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    fileUrlFieldCubit.clear();

    fileTypeFieldCubit.clear();

    fileNameFieldCubit.clear();

    debugPrint('AnnouncementAttachmentFormManager | clear |'
        '\n fileUrlPickedFile: ${fileUrlFieldCubit.state.pickedFile?.path}'
        '\n fileType: ${fileTypeFieldCubit.state.value}'
        '\n fileName: ${fileNameFieldCubit.state.value}');
  }

  /// ------- Get AnnouncementAttachmentEntity from form -------
  AnnouncementAttachmentEntity? getAnnouncementAttachmentEntity({
    String? systemAnnouncementId,
  }) {
    // Validation is only required if creating a new systemAnnouncement
    final bool isCreating = systemAnnouncementId == null;

    if (!validate(isCreating: isCreating)) return null;

    return AnnouncementAttachmentEntity(
      fileUrl: fileUrl,
      fileType: fileType,
      fileName: fileName,
    );
  }
}
