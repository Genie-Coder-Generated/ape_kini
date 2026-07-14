import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:customer/constants/customer_txt_const.dart';
import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:customer/views/widgets/customer_search_field.dart';

import 'customer_app_bar_action_list.dart';

class CustomerAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomerAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: CustomerTxtConst.customers,
      actions: customerAppBarActionList,
      bottomChild: const Padding(
        padding: EdgeInsets.all(8.0),
        child: CustomerSearchField(),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 80);
}
