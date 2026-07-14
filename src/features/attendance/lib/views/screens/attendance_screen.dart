import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:attendance/views/widgets/create_attendance_float_btn.dart';

import 'package:attendance/views/widgets/attendance_app_bar.dart';

import 'package:attendance/views/widgets/attendance_list_loader.dart';

class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AttendanceAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const AttendanceListLoader(),
      ),
      floatingActionButton: const CreateAttendanceFloatBtn(),
    );
  }
}
