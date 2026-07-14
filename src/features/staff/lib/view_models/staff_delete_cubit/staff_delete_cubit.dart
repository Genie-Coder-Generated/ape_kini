import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:staff/staff.dart';
import 'package:staff/applications/data/models/staff_delete_data.dart';
import 'package:staff/applications/managers/staff_data_manager.dart';
import 'package:staff/applications/data/builders/i_builder/i_staff_data_builder.dart';
import 'package:staff/applications/managers/staff_form_manager.dart';
import 'package:staff/domain/entities/staff_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

import 'package:staff/applications/managers/staff_image_state_manager.dart';

part 'staff_delete_state.dart';

class StaffDeleteCubit extends Cubit<StaffDeleteState> {
  StaffDeleteCubit({
    required this.staffFormManager,
    required this.staffDataBuilder,
    required this.staffDataManager,
    required this.staffImageStateManager,
    required this.shopSelectionCubit,
  }) : super(const StaffDeleteState());

  final StaffFormManager staffFormManager;
  final StaffDataManager staffDataManager;
  final IStaffDataBuilder staffDataBuilder;

  final StaffImageStateManager staffImageStateManager;

  final ShopSelectionCubit shopSelectionCubit;

  ImageFieldCubit get imgUrlFieldCubit => staffFormManager.imgUrlCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteStaffFromForm({
    required String staffId,
  }) async {
    await deleteStaff(
      staffId: staffId,
      imgUrl: imgUrlFieldCubit.state.imageUrl,
      imgUrlCubit: imgUrlFieldCubit,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteStaffByEntity({
    required StaffEntity staffEntity,
  }) async {
    await deleteStaff(
      staffId: staffEntity.userId,
      imgUrl: staffEntity.imgUrl,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteStaff({
    required String? staffId,
    String? imgUrl,
    ImageFieldCubit? imgUrlCubit,
  }) async {
    final StaffDeleteData? deleteData = _buildStaffDeleteData(
      staffId: staffId,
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
        // 1. Erase Staff document data
        staffDataManager.deleteStaffInfo(
          staffDeleteData: deleteData,
        ),

        // 2. Clean up Staff Images

        staffImageStateManager.deleteImage(
          imgUrl: imgUrl,
          cubit: imgUrlCubit,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('StaffDeleteCubit | deleteStaff | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  StaffDeleteData? _buildStaffDeleteData({
    required String? staffId,
  }) {
    final String? shopId = shopSelectionCubit.selectedShop?.id;

    return staffDataBuilder.buildDeleteData(
      staffId: staffId,
      shopId: shopId,
    );
  }
}
