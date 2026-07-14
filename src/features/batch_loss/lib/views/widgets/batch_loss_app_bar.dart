import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:batch_loss/constants/batch_loss_txt_const.dart';
import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:batch_loss/views/widgets/batch_loss_search_field.dart';

import 'batch_loss_app_bar_action_list.dart';

class BatchLossAppBar extends StatelessWidget implements PreferredSizeWidget {
  const BatchLossAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: BatchLossTxtConst.batchLosss,
      actions: batchLossAppBarActionList,
      bottomChild: const Padding(
        padding: EdgeInsets.all(8.0),
        child: BatchLossSearchField(),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 80);
}
