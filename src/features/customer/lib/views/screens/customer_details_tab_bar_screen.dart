import 'package:flutter/material.dart';
import 'package:reusable_tab_bar/reusable_tab_bar.dart';
import 'package:customer/views/widgets/tab_bar/customer_details_tab_bar.dart';
import 'package:customer/views/widgets/tab_bar/customer_details_tab_views.dart';
import 'package:customer/views/widgets/tab_bar/customer_details_tab_fab_buttons.dart';

class CustomerDetailsTabBarScreen extends StatelessWidget {
  const CustomerDetailsTabBarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SimpleTabBarScreen(
      // ✅ Required properties
      pages: CustomerDetailsTabViews.build(),
      tabBarBuilder: (controller) =>
          CustomerDetailsTabBar(controller: controller),

      // ✅ Optional initial index
      initialIndex: 0,

      // ✅ Optional FAB buttons
      fabButtons: CustomerDetailsTabFabButtons.build(),
    );
  }
}
