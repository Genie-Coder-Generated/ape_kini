import 'package:issue/data/enums/issue_type.dart';

import 'package:issue/data/enums/issue_priority.dart';

import 'package:issue/data/enums/issue_status.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:issue/applications/data/builders/i_builder/i_issue_data_builder.dart';
import 'package:issue/applications/data/models/issue_form_data.dart';
import 'package:issue/applications/managers/issue_data_manager.dart';
import 'package:issue/applications/managers/issue_form_manager.dart';

import 'package:issue/applications/managers/issue_image_state_manager.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:issue/issue.dart';

part 'edit_issue_state.dart';

class EditIssueCubit extends Cubit<EditIssueState> {
  EditIssueCubit({
    required this.issueFormManager,
    required this.issueDataManager,
    required this.issueDataBuilder,
    required this.issueImageStateManager,
  }) : super(const EditIssueState());

  // ------- Field declarations -------
  final IssueFormManager issueFormManager;
  final IssueDataManager issueDataManager;
  final IIssueDataBuilder issueDataBuilder;

  final IssueImageStateManager issueImageStateManager;

  ImageFieldCubit get screenshotUrlFieldCubit =>
      issueFormManager.screenshotUrlCubit;

  DateTimeCubit get resolvedAtFieldCubit => issueFormManager.resolvedAtCubit;

  TextFieldCubit get reporterIdFieldCubit =>
      issueFormManager.reporterManager.idCubit;

  TextFieldCubit get reporterNameFieldCubit =>
      issueFormManager.reporterManager.nameCubit;

  TextFieldCubit get reporterImgUrlFieldCubit =>
      issueFormManager.reporterManager.imgUrlCubit;

  TextFieldCubit get assignedToIdFieldCubit =>
      issueFormManager.assignedToManager.idCubit;

  TextFieldCubit get assignedToNameFieldCubit =>
      issueFormManager.assignedToManager.nameCubit;

  EnumOptionCubit<IssueType> get issueTypeNameFieldCubit =>
      issueFormManager.issueTypeManager.nameCubit;

  EnumOptionCubit<IssuePriority> get priorityNameFieldCubit =>
      issueFormManager.priorityManager.nameCubit;

  EnumOptionCubit<IssueStatus> get statusNameFieldCubit =>
      issueFormManager.statusManager.nameCubit;

  TextFieldCubit get descriptionFieldCubit => issueFormManager.descriptionCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    issueFormManager.clear();
    emit(const EditIssueState());
  }

  void initialize(IssueEntity? issue) {
    final bool isUpdate = issue?.id != null;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        issueId: issue?.id,
      ),
    );

    if (!isUpdate || issue == null) return;

    reporterIdFieldCubit.onChanged(issue.reporter?.id);

    reporterNameFieldCubit.onChanged(issue.reporter?.name);

    reporterImgUrlFieldCubit.onChanged(issue.reporter?.imgUrl);

    assignedToIdFieldCubit.onChanged(issue.assignedTo?.id);

    assignedToNameFieldCubit.onChanged(issue.assignedTo?.name);

    descriptionFieldCubit.onChanged(issue.description);
  }

  // -------- Submit Issue Edit Form -------------
  void submitIssueForm({String? issueId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        issueFormManager.validate(isCreating: issueId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Issue Form validation failed')));
      return;
    }

    submit(issueId: issueId);
  }

  // ----- Save / Update the Issue Entity -------
  Future<void> submit({String? issueId}) async {
    final IssueFormData? issueFormData = _buildIssueFormData(issueId: issueId);

    if (issueFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid Issue Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (issueId == null) {
        issueId =
            await issueDataManager.saveIssueInfo(issueFormData: issueFormData);
      } else {
        await issueDataManager.updateIssueInfo(issueFormData: issueFormData);
      }

      await issueImageStateManager.uploadImage(
        issueId: issueId,
        pickedFile: issueFormManager.screenshotUrlPickedFile,
        cubit: screenshotUrlFieldCubit,
      );

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  IssueFormData? _buildIssueFormData({String? issueId}) {
    final IssueEntity? issueEntity = issueFormManager.getIssueEntity(
      issueId: issueId ?? state.issueId,
    );

    return issueDataBuilder.buildFormData(
      issueEntity: issueEntity,
    );
  }
}
