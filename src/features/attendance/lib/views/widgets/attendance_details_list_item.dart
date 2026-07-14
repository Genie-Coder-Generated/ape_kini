import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:attendance/domain/entities/attendance_entity.dart';
import 'package:attendance/view_models/attendance_selection_cubit/attendance_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class AttendanceDetailsListItem extends StatelessWidget {
  const AttendanceDetailsListItem({
    super.key,
    required this.attendance,
  });

  final AttendanceEntity attendance;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<AttendanceSelectionCubit>()
          .selectAttendance(attendanceEntity: attendance),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [],
                ),
              ),
              Text(
                attendance.checkIn?.toTimeAgo ?? '',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
