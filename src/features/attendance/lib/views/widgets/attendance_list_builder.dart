import 'package:flutter/material.dart';
import 'package:attendance/domain/entities/attendance_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:attendance/views/widgets/attendance_list_item.dart';

class AttendanceListBuilder extends StatelessWidget {
  const AttendanceListBuilder({super.key, required this.attendances});

  final List<AttendanceEntity> attendances;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<AttendanceEntity>(
      listData: attendances,
      child: (AttendanceEntity attendance) =>
          AttendanceListItem(attendance: attendance),
    );
  }
}
