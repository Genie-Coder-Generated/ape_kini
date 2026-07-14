import 'package:flutter/material.dart';
import 'package:reusable_tab_bar/reusable_tab_bar.dart';

import 'package:customer/views/widgets/tab_bar/customer_details_tabs.dart';

class CustomerDetailsTabBar extends StatelessWidget {
  final TabController controller;

  const CustomerDetailsTabBar({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return SimpleTabBar(
      controller: controller,
      tabs: CustomerDetailsTabs.build(controller),
    );
  }
}
