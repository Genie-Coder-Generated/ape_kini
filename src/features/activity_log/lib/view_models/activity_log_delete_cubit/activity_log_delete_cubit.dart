import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:activity_log/activity_log.dart';
import 'package:activity_log/applications/data/models/activity_log_delete_data.dart';
import 'package:activity_log/applications/managers/activity_log_data_manager.dart';
import 'package:activity_log/applications/data/builders/i_builder/i_activity_log_data_builder.dart';
import 'package:activity_log/applications/managers/activity_log_form_manager.dart';
import 'package:activity_log/domain/entities/activity_log_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'activity_log_delete_state.dart';

class ActivityLogDeleteCubit extends Cubit<ActivityLogDeleteState> {
  ActivityLogDeleteCubit({
    required this.activityLogFormManager,
    required this.activityLogDataBuilder,
    required this.activityLogDataManager,
  }) : super(const ActivityLogDeleteState());

  final ActivityLogFormManager activityLogFormManager;
  final ActivityLogDataManager activityLogDataManager;
  final IActivityLogDataBuilder activityLogDataBuilder;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteActivityLogFromForm({
    required String activityLogId,
  }) async {
    await deleteActivityLog(
      activityLogId: activityLogId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteActivityLogByEntity({
    required ActivityLogEntity activityLogEntity,
  }) async {
    await deleteActivityLog(
      activityLogId: activityLogEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteActivityLog({
    required String? activityLogId,
  }) async {
    final ActivityLogDeleteData? deleteData = _buildActivityLogDeleteData(
      activityLogId: activityLogId,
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
        // 1. Erase ActivityLog document data
        activityLogDataManager.deleteActivityLogInfo(
          activityLogDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('ActivityLogDeleteCubit | deleteActivityLog | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  ActivityLogDeleteData? _buildActivityLogDeleteData({
    required String? activityLogId,
  }) {
    return activityLogDataBuilder.buildDeleteData(
      activityLogId: activityLogId,
    );
  }
}
