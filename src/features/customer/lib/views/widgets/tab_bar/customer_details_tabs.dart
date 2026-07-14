import 'package:customer/constants/customer_tab_bar_txt_const.dart';

import 'package:flutter/material.dart';
import 'package:reusable_tab_bar/reusable_tab_bar.dart';

/// All tabs for Customer Details TabBar.
abstract class CustomerDetailsTabs {
  static List<Widget> build(TabController controller) {
    return TabBuilder.build(
      tabItems: const [],
      controller: controller,
    );
  }
}
