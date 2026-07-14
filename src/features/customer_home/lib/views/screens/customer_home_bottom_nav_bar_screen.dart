import 'package:bottom_navigation/views/screens/bottom_nav_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:customer_home/views/widgets/customer_home_nav_bar_items.dart';
import 'package:drawer/drawer.dart';

class CustomerHomeBottomNavBarScreen extends StatelessWidget {
  const CustomerHomeBottomNavBarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavScaffold(
      drawer: const AppDrawer(),
      navBarItems: customerHomeNavBarItems,
      pages: customerHomePages,
      // initScreenIndex: 0,
    );
  }
}
