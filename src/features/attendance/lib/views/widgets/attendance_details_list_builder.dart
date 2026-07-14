import 'package:flutter/material.dart';
import 'package:attendance/domain/entities/attendance_entity.dart';
import 'package:attendance/views/widgets/attendance_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class AttendanceDetailsListBuilder extends StatelessWidget {
  const AttendanceDetailsListBuilder({super.key, required this.attendances});

  final List<AttendanceEntity> attendances;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<AttendanceEntity>(
      child: Column(
        children: attendances
            .map((AttendanceEntity attendance) =>
                AttendanceDetailsListItem(attendance: attendance))
            .toList(),
      ),
    );
  }
}
