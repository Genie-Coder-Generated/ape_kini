import 'package:flutter/material.dart';
import 'package:attendance/constants/attendance_txt_const.dart';
import 'attendance_text_field.dart';
import 'attendance_form_submit_button.dart';
import 'package:attendance/domain/entities/attendance_entity.dart';
import 'package:attendance/view_models/edit_attendance_cubit/edit_attendance_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class AttendanceEditForm extends StatelessWidget {
  const AttendanceEditForm({super.key, this.attendance});

  final AttendanceEntity? attendance;

  @override
  Widget build(BuildContext context) {
    final editAttendanceCubit = context.read<EditAttendanceCubit>();
    final formKey = editAttendanceCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditAttendanceCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editAttendanceCubit.state.isUpdate || attendance?.id != null
                  ? AttendanceTxtConst.updateAttendance
                  : AttendanceTxtConst.newAttendance,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Attendance Working Hours input Field -------
            AttendanceTextField(
              labelText: AttendanceTxtConst.attendanceWorkingHours,
              hintText: AttendanceTxtConst.enterAttendanceWorkingHours,
              fieldCubit: editAttendanceCubit.workingHoursFieldCubit,
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 8),

            AttendanceFormSubmitButton(attendanceId: attendance?.id),
          ],
        ),
      ),
    );
  }
}
