import 'package:issue/domain/entities/issue_attachment_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:cross_file/cross_file.dart';

class IssueAttachmentFormManager {
  IssueAttachmentFormManager({
    required this.fileUrlFieldCubit,
    required this.fileTypeFieldCubit,
  });

  // ------- Declare Fields -------

  final ImageFieldCubit fileUrlFieldCubit;

  final TextFieldCubit fileTypeFieldCubit;

  // ------- Getters -------

  ImageFieldCubit get fileUrlCubit => fileUrlFieldCubit;

  TextFieldCubit get fileTypeCubit => fileTypeFieldCubit;

  // ------- Value getters -------

  String? get fileUrl => fileUrlFieldCubit.state.imageUrl;
  XFile? get fileUrlPickedFile => fileUrlFieldCubit.state.pickedFile;

  String? get fileType => fileTypeFieldCubit.state.value;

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

    debugPrint('IssueAttachmentFormManager | clear |'
        '\n fileUrlPickedFile: ${fileUrlFieldCubit.state.pickedFile?.path}'
        '\n fileType: ${fileTypeFieldCubit.state.value}');
  }

  /// ------- Get IssueAttachmentEntity from form -------
  IssueAttachmentEntity? getIssueAttachmentEntity({
    String? issueId,
  }) {
    // Validation is only required if creating a new issue
    final bool isCreating = issueId == null;

    if (!validate(isCreating: isCreating)) return null;

    return IssueAttachmentEntity(
      fileUrl: fileUrl,
      fileType: fileType,
      uploadedAt: isCreating ? DateTime.now() : null,
    );
  }
}
