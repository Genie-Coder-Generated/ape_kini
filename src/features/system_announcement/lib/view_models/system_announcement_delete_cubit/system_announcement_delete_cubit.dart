import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:system_announcement/system_announcement.dart';
import 'package:system_announcement/applications/data/models/system_announcement_delete_data.dart';
import 'package:system_announcement/applications/managers/system_announcement_data_manager.dart';
import 'package:system_announcement/applications/data/builders/i_builder/i_system_announcement_data_builder.dart';
import 'package:system_announcement/applications/managers/system_announcement_form_manager.dart';
import 'package:system_announcement/domain/entities/system_announcement_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'system_announcement_delete_state.dart';

class SystemAnnouncementDeleteCubit
    extends Cubit<SystemAnnouncementDeleteState> {
  SystemAnnouncementDeleteCubit({
    required this.systemAnnouncementFormManager,
    required this.systemAnnouncementDataBuilder,
    required this.systemAnnouncementDataManager,
  }) : super(const SystemAnnouncementDeleteState());

  final SystemAnnouncementFormManager systemAnnouncementFormManager;
  final SystemAnnouncementDataManager systemAnnouncementDataManager;
  final ISystemAnnouncementDataBuilder systemAnnouncementDataBuilder;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteSystemAnnouncementFromForm({
    required String systemAnnouncementId,
  }) async {
    await deleteSystemAnnouncement(
      systemAnnouncementId: systemAnnouncementId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteSystemAnnouncementByEntity({
    required SystemAnnouncementEntity systemAnnouncementEntity,
  }) async {
    await deleteSystemAnnouncement(
      systemAnnouncementId: systemAnnouncementEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteSystemAnnouncement({
    required String? systemAnnouncementId,
  }) async {
    final SystemAnnouncementDeleteData? deleteData =
        _buildSystemAnnouncementDeleteData(
      systemAnnouncementId: systemAnnouncementId,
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
        // 1. Erase SystemAnnouncement document data
        systemAnnouncementDataManager.deleteSystemAnnouncementInfo(
          systemAnnouncementDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint(
          'SystemAnnouncementDeleteCubit | deleteSystemAnnouncement | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  SystemAnnouncementDeleteData? _buildSystemAnnouncementDeleteData({
    required String? systemAnnouncementId,
  }) {
    return systemAnnouncementDataBuilder.buildDeleteData(
      systemAnnouncementId: systemAnnouncementId,
    );
  }
}
