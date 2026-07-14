import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:attendance/attendance.dart';
import 'package:attendance/applications/data/models/attendance_delete_data.dart';
import 'package:attendance/applications/managers/attendance_data_manager.dart';
import 'package:attendance/applications/data/builders/i_builder/i_attendance_data_builder.dart';
import 'package:attendance/applications/managers/attendance_form_manager.dart';
import 'package:attendance/domain/entities/attendance_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'attendance_delete_state.dart';

class AttendanceDeleteCubit extends Cubit<AttendanceDeleteState> {
  AttendanceDeleteCubit({
    required this.attendanceFormManager,
    required this.attendanceDataBuilder,
    required this.attendanceDataManager,
    required this.shopSelectionCubit,
  }) : super(const AttendanceDeleteState());

  final AttendanceFormManager attendanceFormManager;
  final AttendanceDataManager attendanceDataManager;
  final IAttendanceDataBuilder attendanceDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteAttendanceFromForm({
    required String attendanceId,
  }) async {
    await deleteAttendance(
      attendanceId: attendanceId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteAttendanceByEntity({
    required AttendanceEntity attendanceEntity,
  }) async {
    await deleteAttendance(
      attendanceId: attendanceEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteAttendance({
    required String? attendanceId,
  }) async {
    final AttendanceDeleteData? deleteData = _buildAttendanceDeleteData(
      attendanceId: attendanceId,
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
        // 1. Erase Attendance document data
        attendanceDataManager.deleteAttendanceInfo(
          attendanceDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('AttendanceDeleteCubit | deleteAttendance | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  AttendanceDeleteData? _buildAttendanceDeleteData({
    required String? attendanceId,
  }) {
    final String? shopId = shopSelectionCubit.selectedShop?.id;

    return attendanceDataBuilder.buildDeleteData(
      attendanceId: attendanceId,
      shopId: shopId,
    );
  }
}
