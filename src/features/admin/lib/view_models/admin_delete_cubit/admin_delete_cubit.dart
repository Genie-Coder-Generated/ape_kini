import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:admin/admin.dart';
import 'package:admin/applications/data/models/admin_delete_data.dart';
import 'package:admin/applications/managers/admin_data_manager.dart';
import 'package:admin/applications/data/builders/i_builder/i_admin_data_builder.dart';
import 'package:admin/applications/managers/admin_form_manager.dart';
import 'package:admin/domain/entities/admin_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

import 'package:admin/applications/managers/admin_image_state_manager.dart';

part 'admin_delete_state.dart';

class AdminDeleteCubit extends Cubit<AdminDeleteState> {
  AdminDeleteCubit({
    required this.adminFormManager,
    required this.adminDataBuilder,
    required this.adminDataManager,
    required this.adminImageStateManager,
  }) : super(const AdminDeleteState());

  final AdminFormManager adminFormManager;
  final AdminDataManager adminDataManager;
  final IAdminDataBuilder adminDataBuilder;

  final AdminImageStateManager adminImageStateManager;

  ImageFieldCubit get imgUrlFieldCubit => adminFormManager.imgUrlCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteAdminFromForm({
    required String adminId,
  }) async {
    await deleteAdmin(
      adminId: adminId,
      imgUrl: imgUrlFieldCubit.state.imageUrl,
      imgUrlCubit: imgUrlFieldCubit,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteAdminByEntity({
    required AdminEntity adminEntity,
  }) async {
    await deleteAdmin(
      adminId: adminEntity.id,
      imgUrl: adminEntity.imgUrl,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteAdmin({
    required String? adminId,
    String? imgUrl,
    ImageFieldCubit? imgUrlCubit,
  }) async {
    final AdminDeleteData? deleteData = _buildAdminDeleteData(
      adminId: adminId,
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
        // 1. Erase Admin document data
        adminDataManager.deleteAdminInfo(
          adminDeleteData: deleteData,
        ),

        // 2. Clean up Admin Images

        adminImageStateManager.deleteImage(
          imgUrl: imgUrl,
          cubit: imgUrlCubit,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('AdminDeleteCubit | deleteAdmin | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  AdminDeleteData? _buildAdminDeleteData({
    required String? adminId,
  }) {
    return adminDataBuilder.buildDeleteData(
      adminId: adminId,
    );
  }
}
