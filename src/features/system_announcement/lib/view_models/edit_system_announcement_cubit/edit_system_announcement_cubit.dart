import 'package:system_announcement/data/enums/announcement_type.dart';

import 'package:system_announcement/data/enums/target_audience.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:system_announcement/applications/data/builders/i_builder/i_system_announcement_data_builder.dart';
import 'package:system_announcement/applications/data/models/system_announcement_form_data.dart';
import 'package:system_announcement/applications/managers/system_announcement_data_manager.dart';
import 'package:system_announcement/applications/managers/system_announcement_form_manager.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:system_announcement/system_announcement.dart';

part 'edit_system_announcement_state.dart';

class EditSystemAnnouncementCubit extends Cubit<EditSystemAnnouncementState> {
  EditSystemAnnouncementCubit({
    required this.systemAnnouncementFormManager,
    required this.systemAnnouncementDataManager,
    required this.systemAnnouncementDataBuilder,
  }) : super(const EditSystemAnnouncementState());

  // ------- Field declarations -------
  final SystemAnnouncementFormManager systemAnnouncementFormManager;
  final SystemAnnouncementDataManager systemAnnouncementDataManager;
  final ISystemAnnouncementDataBuilder systemAnnouncementDataBuilder;

  TextFieldCubit get titleFieldCubit =>
      systemAnnouncementFormManager.titleCubit;

  SwitchCubit get isActiveSwitchCubit =>
      systemAnnouncementFormManager.isActiveCubit;

  DateTimeCubit get startAtFieldCubit =>
      systemAnnouncementFormManager.startAtCubit;

  DateTimeCubit get endAtFieldCubit => systemAnnouncementFormManager.endAtCubit;

  TextFieldCubit get createdByIdFieldCubit =>
      systemAnnouncementFormManager.createdByManager.idCubit;

  TextFieldCubit get createdByNameFieldCubit =>
      systemAnnouncementFormManager.createdByManager.nameCubit;

  EnumOptionCubit<AnnouncementType> get announcementTypeNameFieldCubit =>
      systemAnnouncementFormManager.announcementTypeManager.nameCubit;

  EnumOptionCubit<TargetAudience> get targetAudienceNameFieldCubit =>
      systemAnnouncementFormManager.targetAudienceManager.nameCubit;

  TextFieldCubit get messageFieldCubit =>
      systemAnnouncementFormManager.messageCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    systemAnnouncementFormManager.clear();
    emit(const EditSystemAnnouncementState());
  }

  void initialize(SystemAnnouncementEntity? systemAnnouncement) {
    final bool isUpdate = systemAnnouncement?.id != null;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        systemAnnouncementId: systemAnnouncement?.id,
      ),
    );

    if (!isUpdate || systemAnnouncement == null) return;

    titleFieldCubit.onChanged(systemAnnouncement.title);

    isActiveSwitchCubit.toggle(value: systemAnnouncement.isActive);

    createdByIdFieldCubit.onChanged(systemAnnouncement.createdBy?.id);

    createdByNameFieldCubit.onChanged(systemAnnouncement.createdBy?.name);

    messageFieldCubit.onChanged(systemAnnouncement.message);
  }

  // -------- Submit SystemAnnouncement Edit Form -------------
  void submitSystemAnnouncementForm({String? systemAnnouncementId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        systemAnnouncementFormManager.validate(
            isCreating: systemAnnouncementId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed(
              'SystemAnnouncement Form validation failed')));
      return;
    }

    submit(systemAnnouncementId: systemAnnouncementId);
  }

  // ----- Save / Update the SystemAnnouncement Entity -------
  Future<void> submit({String? systemAnnouncementId}) async {
    final SystemAnnouncementFormData? systemAnnouncementFormData =
        _buildSystemAnnouncementFormData(
            systemAnnouncementId: systemAnnouncementId);

    if (systemAnnouncementFormData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Invalid SystemAnnouncement Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (systemAnnouncementId == null) {
        systemAnnouncementId =
            await systemAnnouncementDataManager.saveSystemAnnouncementInfo(
                systemAnnouncementFormData: systemAnnouncementFormData);
      } else {
        await systemAnnouncementDataManager.updateSystemAnnouncementInfo(
            systemAnnouncementFormData: systemAnnouncementFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  SystemAnnouncementFormData? _buildSystemAnnouncementFormData(
      {String? systemAnnouncementId}) {
    final SystemAnnouncementEntity? systemAnnouncementEntity =
        systemAnnouncementFormManager.getSystemAnnouncementEntity(
      systemAnnouncementId: systemAnnouncementId ?? state.systemAnnouncementId,
    );

    return systemAnnouncementDataBuilder.buildFormData(
      systemAnnouncementEntity: systemAnnouncementEntity,
    );
  }
}
