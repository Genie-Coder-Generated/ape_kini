import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:revenue/constants/revenue_txt_const.dart';
import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:revenue/views/widgets/revenue_search_field.dart';

import 'revenue_app_bar_action_list.dart';

class RevenueAppBar extends StatelessWidget implements PreferredSizeWidget {
  const RevenueAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: RevenueTxtConst.revenues,
      actions: revenueAppBarActionList,
      bottomChild: const Padding(
        padding: EdgeInsets.all(8.0),
        child: RevenueSearchField(),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 80);
}
