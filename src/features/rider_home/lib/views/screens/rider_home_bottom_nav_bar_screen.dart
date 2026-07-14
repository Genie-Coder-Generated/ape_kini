import 'package:bottom_navigation/views/screens/bottom_nav_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:rider_home/views/widgets/rider_home_nav_bar_items.dart';
import 'package:drawer/drawer.dart';

class RiderHomeBottomNavBarScreen extends StatelessWidget {
  const RiderHomeBottomNavBarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavScaffold(
      drawer: const AppDrawer(),
      navBarItems: riderHomeNavBarItems,
      pages: riderHomePages,
      // initScreenIndex: 0,
    );
  }
}
