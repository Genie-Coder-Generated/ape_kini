import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:batch/constants/batch_txt_const.dart';
import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:batch/views/widgets/batch_search_field.dart';

import 'batch_app_bar_action_list.dart';

class BatchAppBar extends StatelessWidget implements PreferredSizeWidget {
  const BatchAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: BatchTxtConst.batchs,
      actions: batchAppBarActionList,
      bottomChild: const Padding(
        padding: EdgeInsets.all(8.0),
        child: BatchSearchField(),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 80);
}
