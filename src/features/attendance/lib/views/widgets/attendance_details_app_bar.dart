import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:attendance/constants/attendance_txt_const.dart';

import 'attendance_details_app_bar_action_list.dart';

class AttendanceDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const AttendanceDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: AttendanceTxtConst.attendanceDetails,
      actions: attendanceDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
