import 'package:attendance/data/enums/attendance_status.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:attendance/applications/data/builders/i_builder/i_attendance_data_builder.dart';
import 'package:attendance/applications/data/models/attendance_form_data.dart';
import 'package:attendance/applications/managers/attendance_data_manager.dart';
import 'package:attendance/applications/managers/attendance_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:attendance/attendance.dart';

part 'edit_attendance_state.dart';

class EditAttendanceCubit extends Cubit<EditAttendanceState> {
  EditAttendanceCubit({
    required this.attendanceFormManager,
    required this.attendanceDataManager,
    required this.attendanceDataBuilder,
    required this.shopSelectionCubit,
  }) : super(const EditAttendanceState());

  // ------- Field declarations -------
  final AttendanceFormManager attendanceFormManager;
  final AttendanceDataManager attendanceDataManager;
  final IAttendanceDataBuilder attendanceDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  TextFieldCubit get workingHoursFieldCubit =>
      attendanceFormManager.workingHoursCubit;

  EnumOptionCubit<AttendanceStatus> get attendanceStatusNameFieldCubit =>
      attendanceFormManager.attendanceStatusManager.nameCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    attendanceFormManager.clear();
    emit(const EditAttendanceState());
  }

  void initialize(AttendanceEntity? attendance) {
    final bool isUpdate = attendance?.id != null;
    final String? shopId = shopSelectionCubit.selectedShop?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        attendanceId: attendance?.id,
        shopId: shopId,
      ),
    );

    if (!isUpdate || attendance == null) return;

    workingHoursFieldCubit
        .onChanged(attendance.workingHours?.toFormattedString());
  }

  // -------- Submit Attendance Edit Form -------------
  void submitAttendanceForm({String? attendanceId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        attendanceFormManager.validate(isCreating: attendanceId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Attendance Form validation failed')));
      return;
    }

    submit(attendanceId: attendanceId);
  }

  // ----- Save / Update the Attendance Entity -------
  Future<void> submit({String? attendanceId}) async {
    final AttendanceFormData? attendanceFormData =
        _buildAttendanceFormData(attendanceId: attendanceId);

    if (attendanceFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid Attendance Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (attendanceId == null) {
        attendanceId = await attendanceDataManager.saveAttendanceInfo(
            attendanceFormData: attendanceFormData);
      } else {
        await attendanceDataManager.updateAttendanceInfo(
            attendanceFormData: attendanceFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  AttendanceFormData? _buildAttendanceFormData({String? attendanceId}) {
    final AttendanceEntity? attendanceEntity =
        attendanceFormManager.getAttendanceEntity(
      attendanceId: attendanceId ?? state.attendanceId,
    );

    return attendanceDataBuilder.buildFormData(
      attendanceEntity: attendanceEntity,
      shopId: state.shopId,
    );
  }
}
