import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:issue/issue.dart';
import 'package:issue/applications/data/models/issue_delete_data.dart';
import 'package:issue/applications/managers/issue_data_manager.dart';
import 'package:issue/applications/data/builders/i_builder/i_issue_data_builder.dart';
import 'package:issue/applications/managers/issue_form_manager.dart';
import 'package:issue/domain/entities/issue_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

import 'package:issue/applications/managers/issue_image_state_manager.dart';

part 'issue_delete_state.dart';

class IssueDeleteCubit extends Cubit<IssueDeleteState> {
  IssueDeleteCubit({
    required this.issueFormManager,
    required this.issueDataBuilder,
    required this.issueDataManager,
    required this.issueImageStateManager,
  }) : super(const IssueDeleteState());

  final IssueFormManager issueFormManager;
  final IssueDataManager issueDataManager;
  final IIssueDataBuilder issueDataBuilder;

  final IssueImageStateManager issueImageStateManager;

  ImageFieldCubit get screenshotUrlFieldCubit =>
      issueFormManager.screenshotUrlCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteIssueFromForm({
    required String issueId,
  }) async {
    await deleteIssue(
      issueId: issueId,
      screenshotUrl: screenshotUrlFieldCubit.state.imageUrl,
      screenshotUrlCubit: screenshotUrlFieldCubit,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteIssueByEntity({
    required IssueEntity issueEntity,
  }) async {
    await deleteIssue(
      issueId: issueEntity.id,
      screenshotUrl: issueEntity.screenshotUrl,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteIssue({
    required String? issueId,
    String? screenshotUrl,
    ImageFieldCubit? screenshotUrlCubit,
  }) async {
    final IssueDeleteData? deleteData = _buildIssueDeleteData(
      issueId: issueId,
    );

    if (deleteData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Missing required data identifiers.')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      await Future.wait([
        // 1. Erase Issue document data
        issueDataManager.deleteIssueInfo(
          issueDeleteData: deleteData,
        ),

        // 2. Clean up Issue Images

        issueImageStateManager.deleteImage(
          imgUrl: screenshotUrl,
          cubit: screenshotUrlCubit,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('IssueDeleteCubit | deleteIssue | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  IssueDeleteData? _buildIssueDeleteData({
    required String? issueId,
  }) {
    return issueDataBuilder.buildDeleteData(
      issueId: issueId,
    );
  }
}
