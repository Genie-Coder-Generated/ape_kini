import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:batch/constants/batch_txt_const.dart';

import 'batch_details_app_bar_action_list.dart';

class BatchDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const BatchDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: BatchTxtConst.batchDetails,
      actions: batchDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
