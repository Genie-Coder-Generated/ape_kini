import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:batch_loss/constants/batch_loss_txt_const.dart';

import 'batch_loss_details_app_bar_action_list.dart';

class BatchLossDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const BatchLossDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: BatchLossTxtConst.batchLossDetails,
      actions: batchLossDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
