import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:measurement/constants/measurement_txt_const.dart';

import 'measurement_details_app_bar_action_list.dart';

class MeasurementDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const MeasurementDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: MeasurementTxtConst.measurementDetails,
      actions: measurementDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
