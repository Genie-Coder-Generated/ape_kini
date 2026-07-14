import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:activity_log/applications/data/builders/i_builder/i_activity_log_data_builder.dart';
import 'package:activity_log/applications/data/models/activity_log_form_data.dart';
import 'package:activity_log/applications/managers/activity_log_data_manager.dart';
import 'package:activity_log/applications/managers/activity_log_form_manager.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:activity_log/activity_log.dart';

part 'edit_activity_log_state.dart';

class EditActivityLogCubit extends Cubit<EditActivityLogState> {
  EditActivityLogCubit({
    required this.activityLogFormManager,
    required this.activityLogDataManager,
    required this.activityLogDataBuilder,
  }) : super(const EditActivityLogState());

  // ------- Field declarations -------
  final ActivityLogFormManager activityLogFormManager;
  final ActivityLogDataManager activityLogDataManager;
  final IActivityLogDataBuilder activityLogDataBuilder;

  TextFieldCubit get actionFieldCubit => activityLogFormManager.actionCubit;

  TextFieldCubit get entityTypeFieldCubit =>
      activityLogFormManager.entityTypeCubit;

  TextFieldCubit get ipAddressFieldCubit =>
      activityLogFormManager.ipAddressCubit;

  TextFieldCubit get adminIdFieldCubit =>
      activityLogFormManager.adminManager.idCubit;

  TextFieldCubit get adminNameFieldCubit =>
      activityLogFormManager.adminManager.nameCubit;

  TextFieldCubit get adminImgUrlFieldCubit =>
      activityLogFormManager.adminManager.imgUrlCubit;

  TextFieldCubit get changesFieldCubit => activityLogFormManager.changesCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    activityLogFormManager.clear();
    emit(const EditActivityLogState());
  }

  void initialize(ActivityLogEntity? activityLog) {
    final bool isUpdate = activityLog?.id != null;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        activityLogId: activityLog?.id,
      ),
    );

    if (!isUpdate || activityLog == null) return;

    actionFieldCubit.onChanged(activityLog.action);

    entityTypeFieldCubit.onChanged(activityLog.entityType);

    ipAddressFieldCubit.onChanged(activityLog.ipAddress);

    adminIdFieldCubit.onChanged(activityLog.admin?.id);

    adminNameFieldCubit.onChanged(activityLog.admin?.name);

    adminImgUrlFieldCubit.onChanged(activityLog.admin?.imgUrl);

    changesFieldCubit.onChanged(activityLog.changes);
  }

  // -------- Submit ActivityLog Edit Form -------------
  void submitActivityLogForm({String? activityLogId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        activityLogFormManager.validate(isCreating: activityLogId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('ActivityLog Form validation failed')));
      return;
    }

    submit(activityLogId: activityLogId);
  }

  // ----- Save / Update the ActivityLog Entity -------
  Future<void> submit({String? activityLogId}) async {
    final ActivityLogFormData? activityLogFormData =
        _buildActivityLogFormData(activityLogId: activityLogId);

    if (activityLogFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid ActivityLog Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (activityLogId == null) {
        activityLogId = await activityLogDataManager.saveActivityLogInfo(
            activityLogFormData: activityLogFormData);
      } else {
        await activityLogDataManager.updateActivityLogInfo(
            activityLogFormData: activityLogFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  ActivityLogFormData? _buildActivityLogFormData({String? activityLogId}) {
    final ActivityLogEntity? activityLogEntity =
        activityLogFormManager.getActivityLogEntity(
      activityLogId: activityLogId ?? state.activityLogId,
    );

    return activityLogDataBuilder.buildFormData(
      activityLogEntity: activityLogEntity,
    );
  }
}
