import 'package:issue/data/enums/issue_type.dart';

import 'package:issue/data/enums/issue_priority.dart';

import 'package:issue/data/enums/issue_status.dart';

import 'package:issue/domain/entities/issue_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:cross_file/cross_file.dart';

class IssueFormManager {
  IssueFormManager({
    required this.screenshotUrlFieldCubit,
    required this.resolvedAtFieldCubit,
    required this.issueTypeFieldCubit,
    required this.priorityFieldCubit,
    required this.statusFieldCubit,
    required this.descriptionFieldCubit,
  });

  // ------- Declare Fields -------

  final ImageFieldCubit screenshotUrlFieldCubit;

  final DateTimeCubit resolvedAtFieldCubit;

  final EnumOptionCubit<IssueType> issueTypeFieldCubit;

  final EnumOptionCubit<IssuePriority> priorityFieldCubit;

  final EnumOptionCubit<IssueStatus> statusFieldCubit;

  final TextFieldCubit descriptionFieldCubit;

  // ------- Getters -------

  ImageFieldCubit get screenshotUrlCubit => screenshotUrlFieldCubit;

  DateTimeCubit get resolvedAtCubit => resolvedAtFieldCubit;

  EnumOptionCubit<IssueType> get issueTypeCubit => issueTypeFieldCubit;

  EnumOptionCubit<IssuePriority> get priorityCubit => priorityFieldCubit;

  EnumOptionCubit<IssueStatus> get statusCubit => statusFieldCubit;

  TextFieldCubit get descriptionCubit => descriptionFieldCubit;

  // ------- Value getters -------

  String? get screenshotUrl => screenshotUrlFieldCubit.state.imageUrl;
  XFile? get screenshotUrlPickedFile =>
      screenshotUrlFieldCubit.state.pickedFile;

  DateTime? get resolvedAt => resolvedAtFieldCubit.state.value;

  IssueType? get issueType => issueTypeFieldCubit.state.selectedOption?.type;

  IssuePriority? get priority => priorityFieldCubit.state.selectedOption?.type;

  IssueStatus? get status => statusFieldCubit.state.selectedOption?.type;

  String? get description => descriptionFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    screenshotUrlFieldCubit.clear();

    resolvedAtFieldCubit.clear();

    issueTypeFieldCubit.unSelectOption();

    priorityFieldCubit.unSelectOption();

    statusFieldCubit.unSelectOption();

    descriptionFieldCubit.clear();

    debugPrint('IssueFormManager | clear |'
        '\n screenshotUrlPickedFile: ${screenshotUrlFieldCubit.state.pickedFile?.path}'
        '\n resolvedAt: ${resolvedAtFieldCubit.state.value}'
        '\n issueType: ${issueTypeFieldCubit.state.selectedOption?.type?.name}'
        '\n priority: ${priorityFieldCubit.state.selectedOption?.type?.name}'
        '\n status: ${statusFieldCubit.state.selectedOption?.type?.name}'
        '\n description: ${descriptionFieldCubit.state.value}');
  }

  /// ------- Get IssueEntity from form -------
  IssueEntity? getIssueEntity({
    String? issueId,
  }) {
    // Validation is only required if creating a new issue
    final bool isCreating = issueId == null;

    if (!validate(isCreating: isCreating)) return null;

    return IssueEntity(
      id: issueId,
      screenshotUrl: screenshotUrl,
      resolvedAt: resolvedAt,
      createdAt: isCreating ? DateTime.now() : null,
      issueType: issueType,
      priority: priority,
      status: status,
      description: description,
    );
  }
}
