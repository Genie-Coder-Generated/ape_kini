import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:staff/constants/staff_txt_const.dart';
import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:staff/views/widgets/staff_search_field.dart';

import 'staff_app_bar_action_list.dart';

class StaffAppBar extends StatelessWidget implements PreferredSizeWidget {
  const StaffAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: StaffTxtConst.staffs,
      actions: staffAppBarActionList,
      bottomChild: const Padding(
        padding: EdgeInsets.all(8.0),
        child: StaffSearchField(),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 80);
}
