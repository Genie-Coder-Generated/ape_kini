import 'package:issue/domain/entities/issue_comment_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:common/domain/entities/profile_entity.dart';

class IssueCommentFormManager {
  IssueCommentFormManager({
    required this.messageFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit messageFieldCubit;

  // ------- Getters -------

  TextFieldCubit get messageCubit => messageFieldCubit;

  // ------- Value getters -------

  String? get message => messageFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    messageFieldCubit.clear();

    debugPrint('IssueCommentFormManager | clear |'
        '\n message: ${messageFieldCubit.state.value}');
  }

  /// ------- Get IssueCommentEntity from form -------
  IssueCommentEntity? getIssueCommentEntity({
    String? issueId,
  }) {
    // Validation is only required if creating a new issue
    final bool isCreating = issueId == null;

    if (!validate(isCreating: isCreating)) return null;

    return IssueCommentEntity(
      commentId: issueId,
      createdAt: isCreating ? DateTime.now() : null,
      message: message,
    );
  }
}
