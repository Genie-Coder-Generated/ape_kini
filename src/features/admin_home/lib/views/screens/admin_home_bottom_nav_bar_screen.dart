import 'package:bottom_navigation/views/screens/bottom_nav_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:admin_home/views/widgets/admin_home_nav_bar_items.dart';
import 'package:drawer/drawer.dart';

class AdminHomeBottomNavBarScreen extends StatelessWidget {
  const AdminHomeBottomNavBarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavScaffold(
      drawer: const AppDrawer(),
      navBarItems: adminHomeNavBarItems,
      pages: adminHomePages,
      // initScreenIndex: 0,
    );
  }
}
