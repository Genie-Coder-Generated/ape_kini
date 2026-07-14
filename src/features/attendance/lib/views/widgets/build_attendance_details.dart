import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:attendance/domain/entities/attendance_entity.dart';
import 'package:attendance/view_models/attendance_selection_cubit/attendance_selection_cubit.dart';
import 'package:attendance/view_models/edit_attendance_cubit/edit_attendance_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:attendance/constants/attendance_txt_const.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BuildAttendanceDetails extends StatelessWidget {
  const BuildAttendanceDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AttendanceSelectionCubit, AttendanceSelectionState>(
      builder: (context, state) {
        if (state is AttendanceSelected) {
          final AttendanceEntity attendance = state.attendanceEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Attendance WorkingHours Info -------
              Text(attendance.workingHours.toString(),
                  style: AppTextStyles.titleLarge),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No attendance selected.');
        }
      },
    );
  }
}
