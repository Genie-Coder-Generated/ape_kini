import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:staff/views/widgets/create_staff_float_btn.dart';

import 'package:staff/views/widgets/staff_app_bar.dart';

import 'package:staff/views/widgets/staff_list_loader.dart';

class StaffScreen extends StatelessWidget {
  const StaffScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const StaffAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const StaffListLoader(),
      ),
      floatingActionButton: const CreateStaffFloatBtn(),
    );
  }
}
