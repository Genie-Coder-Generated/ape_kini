import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shift/shift.dart';
import 'package:shift/applications/data/models/shift_delete_data.dart';
import 'package:shift/applications/managers/shift_data_manager.dart';
import 'package:shift/applications/data/builders/i_builder/i_shift_data_builder.dart';
import 'package:shift/applications/managers/shift_form_manager.dart';
import 'package:shift/domain/entities/shift_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'shift_delete_state.dart';

class ShiftDeleteCubit extends Cubit<ShiftDeleteState> {
  ShiftDeleteCubit({
    required this.shiftFormManager,
    required this.shiftDataBuilder,
    required this.shiftDataManager,
    required this.riderSelectionCubit,
  }) : super(const ShiftDeleteState());

  final ShiftFormManager shiftFormManager;
  final ShiftDataManager shiftDataManager;
  final IShiftDataBuilder shiftDataBuilder;

  final RiderSelectionCubit riderSelectionCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteShiftFromForm({
    required String shiftId,
  }) async {
    await deleteShift(
      shiftId: shiftId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteShiftByEntity({
    required ShiftEntity shiftEntity,
  }) async {
    await deleteShift(
      shiftId: shiftEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteShift({
    required String? shiftId,
  }) async {
    final ShiftDeleteData? deleteData = _buildShiftDeleteData(
      shiftId: shiftId,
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
        // 1. Erase Shift document data
        shiftDataManager.deleteShiftInfo(
          shiftDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('ShiftDeleteCubit | deleteShift | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  ShiftDeleteData? _buildShiftDeleteData({
    required String? shiftId,
  }) {
    final String? riderId = riderSelectionCubit.selectedRider?.id;

    return shiftDataBuilder.buildDeleteData(
      shiftId: shiftId,
      riderId: riderId,
    );
  }
}
